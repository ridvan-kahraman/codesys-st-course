(*==============================================================================
	Name		: PRG_ExtractionStation
	Brief		: Extraction Station Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Extraction Station Program

PROGRAM PRG_ExtractionStation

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
	fbSignalMonitor	: FB_SignalMonitor;	// Monitors That A Signal Comes In Time
	
END_VAR


// --- Main Logic ---

CASE (uiState) OF
	
	0:	// Disabled
		
		GVL_Actuators.g_xProductsInfeedEnable := FALSE;
		IF	i_xStart			AND
			NOT i_xStop			AND
			NOT i_xEmergency	AND
			NOT i_xHold			THEN
			
			GVL_GenericDevices.g_fbPistonDevice.i_xEnableGenericDevice	:= TRUE;
			uiState														:= 10;
			
		END_IF
		
	10:	// Move Piston Back
		
		GVL_GenericDevices.g_fbPistonDevice.i_xDeviceCmd := FALSE;
		IF GVL_GenericDevices.g_fbPistonDevice.o_eDeviceState = EN_DeviceState.Disabled THEN
			
			uiState := 20;
			
		END_IF
		
	20:	// Wait for Product
		
		GVL_Actuators.g_xProductsInfeedEnable := TRUE;
		IF	GVL_Sensors.g_xProductOnPistonStartSensor	AND
			NOT GVL_Sensors.g_xProductForLeverPickup	THEN
			
			uiState := 30;
			
		END_IF
		
	30:	// Move Product Forward
		
		fbSignalMonitor.i_xEnable			:= TRUE;
		fbSignalMonitor.i_xSignalToMonitor	:= GVL_Sensors.g_xProductForLeverPickup;
		
		GVL_GenericDevices.g_fbPistonDevice.i_xDeviceCmd := TRUE;
		IF GVL_GenericDevices.g_fbPistonDevice.o_eDeviceState = EN_DeviceState.Enabled THEN
			
			fbSignalMonitor.i_xEnable	:= FALSE;
			uiState						:= 10;
			
		END_IF
		
	500:	// Hold State
		
		IF NOT i_xHold THEN
			
			uiState		:= uiHoldState;
			uiHoldState	:= 0;
			
		END_IF
		
	1000:	// Stopping State
		
		IF	GVL_GenericDevices.g_fbPistonDevice.o_eDeviceState = EN_DeviceState.Enabled		OR
			GVL_GenericDevices.g_fbPistonDevice.o_eDeviceState = EN_DeviceState.Disabled	THEN
			
			uiState := 0;
			
		END_IF
	
ELSE
	
	uiState := 0;	// Unknown State: Back to 0
	
END_CASE



// --- Emergency Management ---

IF uiState <> UINT#0 AND i_xEmergency THEN
	
	uiState														:= 0;
	GVL_GenericDevices.g_fbPistonDevice.i_xEnableGenericDevice	:= FALSE;
	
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
fbSignalMonitor(
	i_xReset	:= GVL_Buttons.g_xResetButton);

GVL_SignalManagement.g_fbSignalManagement(
	i_xSignalActive		:= fbSignalMonitor.o_xFault,
	i_sSignalName		:= 'Product for Lever Pickup Sensor',
	i_uiSignalId		:= 37,
	i_eSignalType		:= EN_SignalType.Alarm,
	i_xAutoReset		:= FALSE,
	i_xReset			:= GVL_Buttons.g_xResetButton,
	io_stSignalList		:= GVL_SignalManagement.g_stGlobalSignalList);
