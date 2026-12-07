(*==============================================================================
	Name		: PRG_ElevatorStation
	Brief		: Elevator Station Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Elevator Station Program

PROGRAM PRG_ElevatorStation

VAR_INPUT
	
	// Station Commands
	i_xStart		: BOOL;	// Start Request (From PRG_Main)
	i_xStop			: BOOL;	// Stop Request (From PRG_Main)
	i_xHold			: BOOL;	// Hold Request (From PRG_Main)
	i_xEmergency	: BOOL;	// Emergency Stop Or Active Alarm (From StationCall_Action, TRUE = Stop)
	
END_VAR

VAR_OUTPUT
	
	// Station Status
	o_eStationState	: EN_StationState;	// Station State (Read by PRG_Main)
	
END_VAR

VAR
	
	// Station Sequence
	uiState			: UINT;	// Sequence Step (CASE Step Number, 0 = Idle)
	uiHoldState		: UINT;	// Step to Resume After A Hold
	xHoldRequest	: BOOL;	// Hold Requested (Taken at the Next Step That Can Hold)
	
	// Fault Detection
	tonFaultTimer	: TON;	// Timer for Fault Detection
	
END_VAR


// --- Main Logic ---

CASE (uiState) OF
	
	0:	// Disabled
		
		tonFaultTimer.IN := FALSE;
		IF	i_xStart			AND
			NOT i_xStop			AND
			NOT i_xEmergency	AND
			NOT i_xHold			THEN
			
			uiState := 10;
			
		END_IF
		
	10:	// Wait for Lever Left
		
		IF GVL_GenericDevices.g_fbLeverDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			GVL_GenericDevices.g_fbElevatorDevice.i_xEnableGenericDevice	:= TRUE;
			uiState															:= 20;
			
		END_IF
		
	20:	// Move Elevator Down to Bottom Sensor
		
		GVL_GenericDevices.g_fbElevatorDevice.i_xDeviceCmd := FALSE;
		IF GVL_GenericDevices.g_fbElevatorDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			uiState := 30;
			
		END_IF
		
	30:	// Wait for Product and Elevator Ready
		
		IF	GVL_Sensors.g_xProductOnElevator											AND
			GVL_GenericDevices.g_fbLeverDevice.o_eDeviceState = EN_DeviceState.Disabled	AND
			NOT GVL_Sensors.g_xProductOnDrillingStation									THEN
			
			uiState := 40;
			
		END_IF
		
	40:	// Move Elevator Up
		
		GVL_GenericDevices.g_fbElevatorDevice.i_xDeviceCmd := TRUE;
		IF GVL_GenericDevices.g_fbElevatorDevice.o_eDeviceState = EN_DeviceState.Enabled THEN
			
			uiState				:= 50;
			tonFaultTimer.IN	:= TRUE;
			
		END_IF
		
	50:	// Wait for Product to Be Unloaded Onto the Drilling Station
		
		// The Watchdog Runs Only While the Drilling Station Waits for the Product
		tonFaultTimer.IN := PRG_DrillingStation.uiState = UINT#20;
		
		IF	NOT GVL_Sensors.g_xProductOnElevator	AND
			GVL_Sensors.g_xProductOnDrillingStation	THEN
			
			uiState				:= 10;
			tonFaultTimer.IN	:= FALSE;
			
		END_IF
		
	500:	// Hold State
		
		// Watchdog Paused (It Starts Again In the Saved State)
		tonFaultTimer.IN := FALSE;
		
		IF NOT i_xHold THEN
			
			uiState		:= uiHoldState;
			uiHoldState	:= 0;
			
		END_IF
		
	1000:	// Stopping State
		
		IF	GVL_GenericDevices.g_fbElevatorDevice.o_eDeviceState = EN_DeviceState.Disabled	OR
			GVL_GenericDevices.g_fbElevatorDevice.o_eDeviceState = EN_DeviceState.Enabled	THEN
			
			uiState := 0;
			
		END_IF
	
ELSE
	
	uiState := 0;	// Unknown State: Back to 0
	
END_CASE

tonFaultTimer(
	PT	:= T#0.2S);



// --- Emergency Management ---

IF uiState <> UINT#0 AND i_xEmergency THEN
	
	uiState															:= 0;
	GVL_GenericDevices.g_fbElevatorDevice.i_xEnableGenericDevice	:= FALSE;
	
END_IF



// --- Stop Management ---

IF	uiState <> UINT#0		AND
	uiState <> UINT#1000	AND
	i_xStop					THEN
	
	uiState := 1000;
	
END_IF



// --- Hold Management ---

IF	uiState <> UINT#0		AND
	uiState <> UINT#500		AND
	uiState <> UINT#1000	AND
	i_xHold					THEN
	
	xHoldRequest := TRUE;
	
END_IF

IF	uiState <> UINT#500	AND
	uiState <> UINT#20	AND
	uiState <> UINT#40	AND
	xHoldRequest		THEN
	
	xHoldRequest	:= FALSE;
	uiHoldState		:= uiState;
	uiState			:= 500;
	
END_IF

// Station State Management
IF (uiState = UINT#0) THEN
	
	o_eStationState := EN_StationState.NotRunning;
	
ELSIF (uiState = UINT#500) THEN
	
	o_eStationState := EN_StationState.Holding;
	
ELSIF (uiState = UINT#1000) THEN
	
	o_eStationState := EN_StationState.Stopping;
	
ELSE
	
	o_eStationState := EN_StationState.Running;
	
END_IF



// --- Station Fault Management ---

// Product on Elevator Sensor Fault
GVL_SignalManagement.g_fbSignalManagement(
	i_xSignalActive		:= tonFaultTimer.Q AND GVL_Sensors.g_xProductOnElevator,
	i_sSignalName		:= 'Product on Elevator Sensor Fault',
	i_uiSignalId		:= 40,
	i_eSignalType		:= EN_SignalType.Alarm,
	i_xAutoReset		:= FALSE,
	i_xReset			:= GVL_Buttons.g_xResetButton,
	io_stSignalList		:= GVL_SignalManagement.g_stGlobalSignalList);



// --- Product on Drilling Station Sensor OR Air Actuation Fault ---

GVL_SignalManagement.g_fbSignalManagement(
	i_xSignalActive		:= tonFaultTimer.Q AND NOT GVL_Sensors.g_xProductOnDrillingStation,
	i_sSignalName		:= 'Product on Drilling Station Sensor OR Air Actuation Fault',
	i_uiSignalId		:= 41,
	i_eSignalType		:= EN_SignalType.Alarm,
	i_xAutoReset		:= FALSE,
	i_xReset			:= GVL_Buttons.g_xResetButton,
	io_stSignalList		:= GVL_SignalManagement.g_stGlobalSignalList);
