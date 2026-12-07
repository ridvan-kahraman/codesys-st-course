(*==============================================================================
	Name		: PRG_LeverStation
	Brief		: Lever Station Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Lever Station Program

PROGRAM PRG_LeverStation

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
	fbSignalMonitor1	: FB_SignalMonitor;	// Product for Lever Pickup Sensor Fault
	fbSignalMonitor2	: FB_SignalMonitor;	// Product on Elevator Sensor Fault
	
END_VAR


// --- Main Logic ---

CASE uiState OF
	
	0:	// Disabled
		
		IF	i_xStart			AND
			NOT i_xStop			AND
			NOT i_xEmergency	AND
			NOT i_xHold			THEN
			
			GVL_GenericDevices.g_fbLeverDevice.i_xEnableGenericDevice			:= TRUE;
			GVL_GenericDevices.g_fbLeverGripperDevice.i_xEnableGenericDevice	:= TRUE;
			GVL_GenericDevices.g_fbLeverGripperDevice.i_xDeviceCmd				:= FALSE;
			uiState																:= 10;
			
		END_IF
		
	10:	// Move Lever Left
		
		GVL_GenericDevices.g_fbLeverDevice.i_xDeviceCmd := FALSE;
		IF GVL_GenericDevices.g_fbLeverDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			uiState := 20;
			
		END_IF
		
	20:	// Wait for Product
		
		IF	GVL_Sensors.g_xProductForLeverPickup											AND
			NOT GVL_Sensors.g_xProductOnElevator											AND
			GVL_GenericDevices.g_fbElevatorDevice.o_eDeviceState = EN_DeviceState.Disabled	THEN
			
			uiState := 30;
			
		END_IF
		
	30:	// Enable the Gripper
		
		GVL_GenericDevices.g_fbLeverGripperDevice.i_xDeviceCmd := TRUE;
		IF GVL_GenericDevices.g_fbLeverGripperDevice.o_eDeviceState = EN_DeviceState.Enabled THEN
			
			uiState := 40;
			
		END_IF
		
	40:	// Move Lever Right
		
		fbSignalMonitor1.i_xEnable			:= TRUE;
		fbSignalMonitor1.i_xSignalToMonitor	:= NOT GVL_Sensors.g_xProductForLeverPickup;
		
		GVL_GenericDevices.g_fbLeverDevice.i_xDeviceCmd := TRUE;
		IF GVL_GenericDevices.g_fbLeverDevice.o_eDeviceState = EN_DeviceState.Enabled THEN
			
			fbSignalMonitor1.i_xEnable	:= FALSE;
			uiState						:= 50;
			
		END_IF
		
	50:	// Release the Gripper
		
		fbSignalMonitor2.i_xEnable			:= TRUE;
		fbSignalMonitor2.i_xSignalToMonitor	:= GVL_Sensors.g_xProductOnElevator;
		
		GVL_GenericDevices.g_fbLeverGripperDevice.i_xDeviceCmd := FALSE;
		IF GVL_GenericDevices.g_fbLeverGripperDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			fbSignalMonitor2.i_xEnable	:= FALSE;
			uiState						:= 10;
			
		END_IF
		
	500:	// Hold State
		
		IF NOT i_xHold THEN
			
			uiState		:= uiHoldState;
			uiHoldState	:= 0;
			
		END_IF
		
	1000:	// Stopping State
		
		GVL_GenericDevices.g_fbLeverGripperDevice.i_xDeviceCmd := FALSE;
		IF	GVL_GenericDevices.g_fbLeverGripperDevice.o_eDeviceState = EN_DeviceState.Disabled																			AND
			(GVL_GenericDevices.g_fbLeverDevice.o_eDeviceState = EN_DeviceState.Enabled OR GVL_GenericDevices.g_fbLeverDevice.o_eDeviceState = EN_DeviceState.Disabled)	THEN
			
			uiState := 0;
			
		END_IF
	
ELSE
	
	uiState := 0;	// Unknown State: Back to 0
	
END_CASE



// --- Emergency Management ---

IF uiState <> UINT#0 AND i_xEmergency THEN
	
	uiState																:= 0;
	GVL_GenericDevices.g_fbLeverDevice.i_xEnableGenericDevice			:= FALSE;
	GVL_GenericDevices.g_fbLeverGripperDevice.i_xEnableGenericDevice	:= FALSE;
	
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

IF uiState <> UINT#500 AND xHoldRequest THEN
	
	xHoldRequest	:= FALSE;
	uiHoldState		:= uiState;
	uiState			:= 500;
	
END_IF



// --- Station State Management ---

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

// Product for Lever Pickup Sensor Fault
fbSignalMonitor1(
	i_xReset	:= GVL_Buttons.g_xResetButton);

GVL_SignalManagement.g_fbSignalManagement(
	i_xSignalActive		:= fbSignalMonitor1.o_xFault,
	i_sSignalName		:= 'Product for Lever Pickup Sensor OR Lever Gripper Fault',
	i_uiSignalId		:= 38,
	i_eSignalType		:= EN_SignalType.Alarm,
	i_xAutoReset		:= FALSE,
	i_xReset			:= GVL_Buttons.g_xResetButton,
	io_stSignalList		:= GVL_SignalManagement.g_stGlobalSignalList);



// --- Product on Elevator Sensor Fault ---

fbSignalMonitor2(
	i_xReset	:= GVL_Buttons.g_xResetButton);

GVL_SignalManagement.g_fbSignalManagement(
	i_xSignalActive		:= fbSignalMonitor2.o_xFault,
	i_sSignalName		:= 'Product on Elevator Sensor Fault',
	i_uiSignalId		:= 39,
	i_eSignalType		:= EN_SignalType.Alarm,
	i_xAutoReset		:= FALSE,
	i_xReset			:= GVL_Buttons.g_xResetButton,
	io_stSignalList		:= GVL_SignalManagement.g_stGlobalSignalList);
