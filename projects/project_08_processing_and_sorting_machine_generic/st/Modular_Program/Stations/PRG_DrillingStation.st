(*==============================================================================
	Name		: PRG_DrillingStation
	Brief		: Drilling Station Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 08
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Drilling Station Program

PROGRAM PRG_DrillingStation

VAR_INPUT
	
	// Station Commands
	i_xStart		: BOOL;	// Start Request (From PRG_Main)
	i_xStop			: BOOL;	// Stop Request (From PRG_Main)
	i_xHold			: BOOL;	// Hold Request (From PRG_Main)
	i_xEmergency	: BOOL;	// Emergency Stop Or Device Fault (From StationCall_Action, TRUE = Stop)
	
END_VAR

VAR_OUTPUT
	
	// Station Status
	o_eStationState	: EN_StationState;	// Station State (Read by PRG_Main)
	
END_VAR

VAR
	
	// Station Sequence
	uiState				: UINT;	// Sequence Step (CASE Step Number, 0 = Idle)
	uiHoldState			: UINT;	// Step to Resume After A Hold
	xHoldRequest		: BOOL;	// Hold Requested (Taken at the Next Step That Can Hold)
	tonDrillingTimer	: TON;	// Drilling Time Step Timer
	
END_VAR


// --- Main Logic ---

CASE (uiState) OF
	
	0:	// Disabled
		
		tonDrillingTimer.IN := FALSE;
		IF	i_xStart			AND
			NOT i_xStop			AND
			NOT i_xEmergency	AND
			NOT i_xHold			THEN
			
			GVL_GenericDevices.g_fbDrillMovementDevice.i_xEnableGenericDevice	:= TRUE;
			GVL_GenericDevices.g_fbDrillActuationDevice.i_xEnableGenericDevice	:= TRUE;
			GVL_GenericDevices.g_fbAirActuationDevice.i_xEnableGenericDevice	:= TRUE;
			
			GVL_GenericDevices.g_fbDrillActuationDevice.i_xDeviceCmd	:= FALSE;
			GVL_GenericDevices.g_fbAirActuationDevice.i_xDeviceCmd		:= FALSE;
			
			uiState := 10;
			
		END_IF
		
	10:	// Move Drill Up
		
		GVL_GenericDevices.g_fbDrillMovementDevice.i_xDeviceCmd := FALSE;
		IF GVL_GenericDevices.g_fbDrillMovementDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			uiState := 20;
			
		END_IF
		
	20:	// Wait for Product
		
		IF GVL_Sensors.g_xProductOnDrillingStation THEN
			
			uiState := 30;
			
		END_IF
		
	30:	// Start the Drill
		
		GVL_GenericDevices.g_fbDrillActuationDevice.i_xDeviceCmd := TRUE;
		IF GVL_GenericDevices.g_fbDrillActuationDevice.o_eDeviceState = EN_DeviceState.Enabled THEN
			
			uiState := 40;
			
		END_IF
		
	40:	// Move Drill Down
		
		GVL_GenericDevices.g_fbDrillMovementDevice.i_xDeviceCmd := TRUE;
		IF GVL_GenericDevices.g_fbDrillMovementDevice.o_eDeviceState = EN_DeviceState.Enabled THEN
			
			uiState := 50;
			
		END_IF
		
	50:	// Wait for Drilling
		
		tonDrillingTimer.IN	:= TRUE;
		tonDrillingTimer.PT	:= T#2S;
		IF tonDrillingTimer.Q THEN
			
			tonDrillingTimer.IN	:= FALSE;
			uiState				:= 60;
			
		END_IF
		
	60:	// Stop the Drill
		
		GVL_GenericDevices.g_fbDrillActuationDevice.i_xDeviceCmd := FALSE;
		IF GVL_GenericDevices.g_fbDrillActuationDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			uiState := 70;
			
		END_IF
		
	70:	// Move Drill Up
		
		GVL_GenericDevices.g_fbDrillMovementDevice.i_xDeviceCmd := FALSE;
		IF GVL_GenericDevices.g_fbDrillMovementDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			uiState := 80;
			
		END_IF
		
	80:	// Wait for Table Ready
		
		IF NOT GVL_Sensors.g_xProductOnTableEntry THEN
			
			uiState := 90;
			
		END_IF
		
	90:	// Activate the Air Actuation
		
		GVL_GenericDevices.g_fbAirActuationDevice.i_xDeviceCmd := TRUE;
		IF GVL_GenericDevices.g_fbAirActuationDevice.o_eDeviceState = EN_DeviceState.Enabled THEN
			
			uiState := 100;
			
		END_IF
		
	100:	// Wait for Product on Table
		
		IF GVL_Sensors.g_xProductOnTableEntry THEN
			
			uiState := 110;
			
		END_IF
		
	110:	// Deactivate the Air Actuation
		
		GVL_GenericDevices.g_fbAirActuationDevice.i_xDeviceCmd := FALSE;
		IF GVL_GenericDevices.g_fbAirActuationDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			uiState := 20;
			
		END_IF
		
	500:	// Hold State
		
		IF NOT i_xHold THEN
			
			uiState		:= uiHoldState;
			uiHoldState	:= 0;
			
		END_IF
		
	1000:	// Stopping State
		
		// Drill and Air Off; The Drill Movement Finishes Its Stroke
		GVL_GenericDevices.g_fbDrillActuationDevice.i_xDeviceCmd	:= FALSE;
		GVL_GenericDevices.g_fbAirActuationDevice.i_xDeviceCmd		:= FALSE;
		IF	GVL_GenericDevices.g_fbDrillActuationDevice.o_eDeviceState = EN_DeviceState.Disabled																						AND
			GVL_GenericDevices.g_fbAirActuationDevice.o_eDeviceState = EN_DeviceState.Disabled																							AND
			(GVL_GenericDevices.g_fbDrillMovementDevice.o_eDeviceState = EN_DeviceState.Enabled OR GVL_GenericDevices.g_fbDrillMovementDevice.o_eDeviceState = EN_DeviceState.Disabled)	THEN
			
			uiState := 0;
			
		END_IF
	
ELSE
	
	uiState := 0;	// Unknown State: Back to 0
	
END_CASE

tonDrillingTimer();



// --- Emergency Management ---

IF uiState <> UINT#0 AND i_xEmergency THEN
	
	uiState																:= 0;
	GVL_GenericDevices.g_fbDrillMovementDevice.i_xEnableGenericDevice	:= FALSE;
	GVL_GenericDevices.g_fbDrillActuationDevice.i_xEnableGenericDevice	:= FALSE;
	GVL_GenericDevices.g_fbAirActuationDevice.i_xEnableGenericDevice	:= FALSE;
	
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
	uiState <> UINT#10	AND
	uiState <> UINT#30	AND
	uiState <> UINT#40	AND
	uiState <> UINT#50	AND
	uiState <> UINT#60	AND
	uiState <> UINT#70	AND
	uiState <> UINT#90	AND
	uiState <> UINT#100	AND
	uiState <> UINT#110	AND
	xHoldRequest		THEN
	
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
