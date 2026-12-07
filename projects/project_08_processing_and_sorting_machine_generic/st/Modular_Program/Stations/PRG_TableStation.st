(*==============================================================================
	Name		: PRG_TableStation
	Brief		: Table Station Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 08
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Table Station Program

PROGRAM PRG_TableStation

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
	uiState			: UINT;	// Sequence Step (CASE Step Number, 0 = Idle)
	uiHoldState		: UINT;	// Step to Resume After A Hold
	xHoldRequest	: BOOL;	// Hold Requested (Taken at the Next Step That Can Hold)
	xColor			: BOOL;	// Color of the Product on the Table (TRUE = Blue)
	
END_VAR


// --- Main Logic ---

CASE (uiState) OF
	
	0:	// Disabled
		
		IF	i_xStart			AND
			NOT i_xStop			AND
			NOT i_xEmergency	AND
			NOT i_xHold			THEN
			
			GVL_GenericDevices.g_fbTableGripperDevice.i_xEnableGenericDevice	:= TRUE;
			GVL_GenericDevices.g_fbTableDevice.i_xEnableGenericDevice			:= TRUE;
			GVL_GenericDevices.g_fbTableGripperDevice.i_xDeviceCmd				:= FALSE;
			GVL_GenericDevices.g_fbTableDevice.i_xDeviceCmd						:= FALSE;
			uiState																:= 10;
			
		END_IF
		
	10:	// Evaluate the Pickup Position Sensor
		
		IF GVL_Sensors.g_xTablePickupPositionSensor THEN
			
			uiState := 50;
			
		ELSE
			
			uiState := 20;
			
		END_IF
		
	20:	// Start Moving Table
		
		GVL_GenericDevices.g_fbTableDevice.i_xDeviceCmd := TRUE;
		IF GVL_GenericDevices.g_fbTableDevice.o_eDeviceState = EN_DeviceState.Enabled THEN
			
			uiState := 30;
			
		END_IF
		
	30:	// Wait for Pickup Position Sensor
		
		IF GVL_Sensors.g_xTablePickupPositionSensor THEN
			
			GVL_GenericDevices.g_fbTableDevice.i_xDeviceCmd	:= FALSE;
			uiState											:= 40;
			
		END_IF
		
	40:	// Check If the Table Stopped
		
		IF GVL_GenericDevices.g_fbTableDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			uiState := 50;
			
		END_IF
		
	50:	// Wait for Product
		
		IF GVL_Sensors.g_xProductOnTableEntry THEN
			
			uiState := 60;
			
		END_IF
		
	60:	// Wait for Color Read
		
		GVL_GenericDevices.g_fbTableGripperDevice.i_xDeviceCmd := TRUE;
		IF GVL_GenericDevices.g_fbTableGripperDevice.o_eDeviceState = EN_DeviceState.Enabled THEN
			
			xColor	:= GVL_Sensors.g_xColorSensor;
			uiState	:= 70;
			
		END_IF
		
	70:	// Move Table
		
		GVL_GenericDevices.g_fbTableDevice.i_xDeviceCmd := TRUE;
		IF GVL_GenericDevices.g_fbTableDevice.o_eDeviceState = EN_DeviceState.Enabled THEN
			
			uiState := 80;
			
		END_IF
		
	80:	// Wait for the Sensor
		
		IF	(NOT xColor AND GVL_Sensors.g_xTableRedDropPositionSensor)	OR
			(xColor AND GVL_Sensors.g_xTableBlueDropPositionSensor)		THEN
			
			GVL_GenericDevices.g_fbTableDevice.i_xDeviceCmd	:= FALSE;
			uiState											:= 90;
			
		END_IF
		
	90:	// Wait for Table to Stop
		
		IF GVL_GenericDevices.g_fbTableDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			uiState := 100;
			
		END_IF
		
	100:	// Wait for Product to Drop
		
		GVL_GenericDevices.g_fbTableGripperDevice.i_xDeviceCmd := FALSE;
		IF GVL_GenericDevices.g_fbTableGripperDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			uiState := 20;
			
		END_IF
		
	500:	// Hold State
		
		IF NOT i_xHold THEN
			
			uiState		:= uiHoldState;
			uiHoldState	:= 0;
			
		END_IF
		
	1000:	// Stopping State
		
		IF	GVL_Sensors.g_xTablePickupPositionSensor					OR
			(xColor AND GVL_Sensors.g_xTableBlueDropPositionSensor)		OR
			(NOT xColor AND GVL_Sensors.g_xTableRedDropPositionSensor)	THEN
			
			GVL_GenericDevices.g_fbTableDevice.i_xDeviceCmd			:= FALSE;
			GVL_GenericDevices.g_fbTableGripperDevice.i_xDeviceCmd	:= FALSE;
			IF	GVL_GenericDevices.g_fbTableDevice.o_eDeviceState = EN_DeviceState.Disabled			AND
				GVL_GenericDevices.g_fbTableGripperDevice.o_eDeviceState = EN_DeviceState.Disabled	THEN
				
				uiState := 0;
				
			END_IF
			
		END_IF
	
ELSE
	
	uiState := 0;	// Unknown State: Back to 0
	
END_CASE



// --- Emergency Management ---

IF uiState <> UINT#0 AND i_xEmergency THEN
	
	uiState																:= 0;
	GVL_GenericDevices.g_fbTableDevice.i_xEnableGenericDevice			:= FALSE;
	GVL_GenericDevices.g_fbTableGripperDevice.i_xEnableGenericDevice	:= FALSE;
	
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
	uiState <> UINT#30	AND
	uiState <> UINT#70	AND
	uiState <> UINT#80	AND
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
