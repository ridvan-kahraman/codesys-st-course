(*==============================================================================
	Name		: PRG_TableStation
	Brief		: Table Station Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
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
	xColor			: BOOL;	// Color of the Product on the Table (TRUE = Blue)
	
	// Sequence Control
	uiSequenceControlState	: UINT;	// Table Position Check Step (Fault Detection Sequence)
	
	// Fault Detection
	xTablePickupSensorFault		: BOOL;		// Table Pickup Position Sensor Fault (TRUE = Fault)
	xTableBlueSensorFault		: BOOL;		// Table Blue Drop Position Sensor Fault (TRUE = Fault)
	xTableRedSensorFault		: BOOL;		// Table Red Drop Position Sensor Fault (TRUE = Fault)
	xTableGripperFault			: BOOL;		// Table Gripper Did Not Pick the Product (TRUE = Fault)
	xTableGripperAlwaysOnFault	: BOOL;		// Table Gripper Sensor Stuck at TRUE (TRUE = Fault)
	rtProductOnTableEntry		: R_TRIG;	// Rising Edge of the Table Entry Product Sensor
	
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
			
			IF GVL_Sensors.g_xProductOnTableEntry THEN
				
				xTableGripperFault := TRUE;
				
			END_IF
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



// --- Station Fault Management ---

CASE (uiSequenceControlState) OF
	
	0:	// Unknown Position
		
		IF GVL_Sensors.g_xTablePickupPositionSensor THEN
			
			uiSequenceControlState := 10;
			
		END_IF
		IF GVL_Sensors.g_xTableBlueDropPositionSensor THEN
			
			uiSequenceControlState := 20;
			
		END_IF
		IF GVL_Sensors.g_xTableRedDropPositionSensor THEN
			
			uiSequenceControlState := 30;
			
		END_IF
		
	10:	// Table Pickup Position
		
		IF NOT GVL_Sensors.g_xTablePickupPositionSensor THEN
			
			uiSequenceControlState := 15;
			
		END_IF
		
		// Fault Detection
		IF GVL_Sensors.g_xTableBlueDropPositionSensor THEN
			
			xTableBlueSensorFault := TRUE;
			
		END_IF
		IF GVL_Sensors.g_xTableRedDropPositionSensor THEN
			
			xTableRedSensorFault := TRUE;
			
		END_IF
		
	15:	// Waiting for Blue
		
		IF GVL_Sensors.g_xTableBlueDropPositionSensor THEN
			
			uiSequenceControlState := 20;
			
		END_IF
		IF GVL_Sensors.g_xTableRedDropPositionSensor THEN
			
			xTableBlueSensorFault := TRUE;
			
		END_IF
		
	20:	// Blue Drop Position
		
		IF NOT GVL_Sensors.g_xTableBlueDropPositionSensor THEN
			
			uiSequenceControlState := 25;
			
		END_IF
		
		// Fault Detection
		IF GVL_Sensors.g_xTableRedDropPositionSensor THEN
			
			xTableRedSensorFault := TRUE;
			
		END_IF
		IF GVL_Sensors.g_xTablePickupPositionSensor THEN
			
			xTablePickupSensorFault := TRUE;
			
		END_IF
		
	25:	// Waiting for Red
		
		IF GVL_Sensors.g_xTableRedDropPositionSensor THEN
			
			uiSequenceControlState := 30;
			
		END_IF
		IF GVL_Sensors.g_xTablePickupPositionSensor THEN
			
			xTableRedSensorFault := TRUE;
			
		END_IF
		
	30:	// Red Drop Position
		
		IF NOT GVL_Sensors.g_xTableRedDropPositionSensor THEN
			
			uiSequenceControlState := 35;
			
		END_IF
		
		// Fault Detection
		IF GVL_Sensors.g_xTablePickupPositionSensor THEN
			
			xTablePickupSensorFault := TRUE;
			
		END_IF
		IF GVL_Sensors.g_xTableBlueDropPositionSensor THEN
			
			xTableBlueSensorFault := TRUE;
			
		END_IF
		
	35:	// Waiting for Pickup Position
		
		IF GVL_Sensors.g_xTablePickupPositionSensor THEN
			
			uiSequenceControlState := 10;
			
		END_IF
		IF GVL_Sensors.g_xTableBlueDropPositionSensor THEN
			
			xTablePickupSensorFault := TRUE;
			
		END_IF
	
ELSE
	
	uiSequenceControlState := 0;	// Unknown State: Back to 0
	
END_CASE

IF	xTablePickupSensorFault	OR
	xTableBlueSensorFault	OR
	xTableRedSensorFault	THEN
	
	uiSequenceControlState := 0;
	
END_IF



// --- Table Pickup Position Sensor Fault ---

GVL_SignalManagement.g_fbSignalManagement(
	i_xSignalActive		:=	xTablePickupSensorFault	OR
							xTableBlueSensorFault	OR
							xTableRedSensorFault,
	i_sSignalName		:= 'Table Sensor Fault',
	i_uiSignalId		:= 46,
	i_eSignalType		:= EN_SignalType.Alarm,
	i_xAutoReset		:= FALSE,
	i_xReset			:= GVL_Buttons.g_xResetButton,
	io_stSignalList		:= GVL_SignalManagement.g_stGlobalSignalList);



// --- Table Gripper Fault ---

GVL_SignalManagement.g_fbSignalManagement(
	i_xSignalActive		:= xTableGripperFault,
	i_sSignalName		:= 'Table Gripper Fault OR Product on Table Entry Sensor Fault',
	i_uiSignalId		:= 47,
	i_eSignalType		:= EN_SignalType.Alarm,
	i_xAutoReset		:= FALSE,
	i_xReset			:= GVL_Buttons.g_xResetButton,
	io_stSignalList		:= GVL_SignalManagement.g_stGlobalSignalList);



// --- Table Gripper Always on Fault ---

GVL_SignalManagement.g_fbSignalManagement(
	i_xSignalActive		:= rtProductOnTableEntry.Q AND GVL_GenericDevices.g_fbAirActuationDevice.o_eDeviceState <> EN_DeviceState.Enabled,
	i_sSignalName		:= 'Table Gripper Always on OR Product on Table Entry Sensor Fault',
	i_uiSignalId		:= 48,
	i_eSignalType		:= EN_SignalType.Alarm,
	i_xAutoReset		:= FALSE,
	i_xReset			:= GVL_Buttons.g_xResetButton,
	io_stSignalList		:= GVL_SignalManagement.g_stGlobalSignalList);

rtProductOnTableEntry(
	CLK	:= GVL_Sensors.g_xProductOnTableEntry);



// --- Reset the Faults ---

IF GVL_Buttons.g_xResetButton THEN
	
	xTablePickupSensorFault	:= FALSE;
	xTableBlueSensorFault	:= FALSE;
	xTableRedSensorFault	:= FALSE;
	xTableGripperFault		:= FALSE;
	
END_IF
