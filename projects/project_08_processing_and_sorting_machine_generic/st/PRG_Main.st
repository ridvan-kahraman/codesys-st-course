(*==============================================================================
	Name		: PRG_Main
	Brief		: Main Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 08
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Main Program

PROGRAM PRG_Main

VAR
	
	// Machine Sequence
	uiState	: UINT;	// Sequence Step (CASE Step Number, 0 = Idle)
	xFault	: BOOL;	// Any Device Fault (TRUE = Fault, Reset With the Reset Button)
	
END_VAR


// --- Main Logic ---

StationCall_Action();
GenericDevicesCall_Action();

IF	GVL_GenericDevices.g_fbPistonDevice.o_eDeviceFault <> EN_DeviceFault.NoFault			OR
	GVL_GenericDevices.g_fbLeverDevice.o_eDeviceFault <> EN_DeviceFault.NoFault				OR
	GVL_GenericDevices.g_fbLeverGripperDevice.o_eDeviceFault <> EN_DeviceFault.NoFault		OR
	GVL_GenericDevices.g_fbElevatorDevice.o_eDeviceFault <> EN_DeviceFault.NoFault			OR
	GVL_GenericDevices.g_fbDrillMovementDevice.o_eDeviceFault <> EN_DeviceFault.NoFault		OR
	GVL_GenericDevices.g_fbDrillActuationDevice.o_eDeviceFault <> EN_DeviceFault.NoFault	OR
	GVL_GenericDevices.g_fbAirActuationDevice.o_eDeviceFault <> EN_DeviceFault.NoFault		OR
	GVL_GenericDevices.g_fbTableDevice.o_eDeviceFault <> EN_DeviceFault.NoFault				OR
	GVL_GenericDevices.g_fbTableGripperDevice.o_eDeviceFault <> EN_DeviceFault.NoFault		THEN
	
	xFault := TRUE;
	
END_IF

IF GVL_Buttons.g_xResetButton THEN
	
	xFault := FALSE;
	
END_IF

CASE (uiState) OF
	
	0:	// Machine Not Running
		
		PRG_ExtractionStation.i_xStart	:= FALSE;
		PRG_LeverStation.i_xStart		:= FALSE;
		PRG_ElevatorStation.i_xStart	:= FALSE;
		PRG_DrillingStation.i_xStart	:= FALSE;
		PRG_TableStation.i_xStart		:= FALSE;
		
		PRG_ExtractionStation.i_xStop	:= FALSE;
		PRG_LeverStation.i_xStop		:= FALSE;
		PRG_ElevatorStation.i_xStop		:= FALSE;
		PRG_DrillingStation.i_xStop		:= FALSE;
		PRG_TableStation.i_xStop		:= FALSE;
		
		// Clear A Hold Request Left by An Emergency Stop Or Alarm
		PRG_ExtractionStation.i_xHold	:= FALSE;
		PRG_LeverStation.i_xHold		:= FALSE;
		PRG_ElevatorStation.i_xHold		:= FALSE;
		PRG_DrillingStation.i_xHold		:= FALSE;
		PRG_TableStation.i_xHold		:= FALSE;
		
		IF	GVL_Buttons.g_xStartButton			AND
			NOT GVL_Buttons.g_xStopButton		AND
			NOT GVL_Buttons.g_xHoldButton		AND
			NOT GVL_Buttons.g_xEmergencyButton	THEN
			
			PRG_ExtractionStation.i_xStart	:= TRUE;
			PRG_LeverStation.i_xStart		:= TRUE;
			PRG_ElevatorStation.i_xStart	:= TRUE;
			PRG_DrillingStation.i_xStart	:= TRUE;
			PRG_TableStation.i_xStart		:= TRUE;
			
			uiState := 10;
			
		END_IF
		
	10:	// Wait for All Stations to Be Running
		
		IF	PRG_ExtractionStation.o_eStationState = EN_StationState.Running	AND
			PRG_LeverStation.o_eStationState = EN_StationState.Running		AND
			PRG_ElevatorStation.o_eStationState = EN_StationState.Running	AND
			PRG_DrillingStation.o_eStationState = EN_StationState.Running	AND
			PRG_TableStation.o_eStationState = EN_StationState.Running		THEN
			
			PRG_ExtractionStation.i_xStart	:= FALSE;
			PRG_LeverStation.i_xStart		:= FALSE;
			PRG_ElevatorStation.i_xStart	:= FALSE;
			PRG_DrillingStation.i_xStart	:= FALSE;
			PRG_TableStation.i_xStart		:= FALSE;
			
			uiState := 20;
			
		END_IF
		
	20:	// Machine Running
		
	500:	// Hold State
		
		IF	PRG_ExtractionStation.o_eStationState = EN_StationState.Holding	AND
			PRG_LeverStation.o_eStationState = EN_StationState.Holding		AND
			PRG_ElevatorStation.o_eStationState = EN_StationState.Holding	AND
			PRG_DrillingStation.o_eStationState = EN_StationState.Holding	AND
			PRG_TableStation.o_eStationState = EN_StationState.Holding		AND
			NOT GVL_Buttons.g_xHoldButton									THEN
			
			PRG_ExtractionStation.i_xHold	:= FALSE;
			PRG_LeverStation.i_xHold		:= FALSE;
			PRG_ElevatorStation.i_xHold		:= FALSE;
			PRG_DrillingStation.i_xHold		:= FALSE;
			PRG_TableStation.i_xHold		:= FALSE;
			
			uiState := 10;
			
		END_IF
		
	1000:	// Stop State
		
		IF	PRG_ExtractionStation.o_eStationState = EN_StationState.NotRunning	AND
			PRG_LeverStation.o_eStationState = EN_StationState.NotRunning		AND
			PRG_ElevatorStation.o_eStationState = EN_StationState.NotRunning	AND
			PRG_DrillingStation.o_eStationState = EN_StationState.NotRunning	AND
			PRG_TableStation.o_eStationState = EN_StationState.NotRunning		THEN
			
			uiState := 0;
			
		END_IF
	
ELSE
	
	uiState := 0;	// Unknown State: Back to 0
	
END_CASE



// --- Emergency Management ---

IF GVL_Buttons.g_xEmergencyButton OR xFault THEN
	
	uiState := 0;
	
END_IF



// --- Stop Management ---

IF	GVL_Buttons.g_xStopButton	AND
	uiState <> UINT#0			AND
	uiState <> UINT#1000		THEN
	
	PRG_ExtractionStation.i_xStop	:= TRUE;
	PRG_LeverStation.i_xStop		:= TRUE;
	PRG_ElevatorStation.i_xStop		:= TRUE;
	PRG_DrillingStation.i_xStop		:= TRUE;
	PRG_TableStation.i_xStop		:= TRUE;
	
	uiState := 1000;
	
END_IF



// --- Hold Management ---

IF	GVL_Buttons.g_xHoldButton	AND
	uiState <> UINT#0			AND
	uiState <> UINT#1000		AND
	uiState <> UINT#500			THEN
	
	PRG_ExtractionStation.i_xHold	:= TRUE;
	PRG_LeverStation.i_xHold		:= TRUE;
	PRG_ElevatorStation.i_xHold		:= TRUE;
	PRG_DrillingStation.i_xHold		:= TRUE;
	PRG_TableStation.i_xHold		:= TRUE;
	
	uiState := 500;
	
END_IF
