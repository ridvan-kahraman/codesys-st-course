(*******************************************************************************
* Name		: PRG_TableStation
* Project	: Codesys Course Project 06
* Brief		: Table Station Program
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Table Station Program

PROGRAM PRG_TableStation

VAR
	
	// Station Sequence
	uiState			: UINT;	// State
	uiHoldState		: UINT;	// Hold State
	xHoldRequest	: BOOL;	// Hold Request
	tonGenericTimer	: TON;	// Generic Timer
	xColor			: BOOL;	// Color
	
END_VAR

VAR_INPUT
	
	// Station Commands
	i_xStart		: BOOL;	// Start
	i_xStop			: BOOL;	// Stop
	i_xHold			: BOOL;	// Hold
	i_xEmergency	: BOOL;	// Emergency
	
END_VAR

VAR_OUTPUT
	
	// Station Status
	o_eStationState	: EN_StationState;	// Station State
	
END_VAR


// --- Main Logic ---

CASE (uiState) OF
	
	0:	// Disabled
		
		GVL_Actuators.g_xTableGripper	:= FALSE;
		GVL_Actuators.g_xMoveTable		:= FALSE;
		IF	i_xStart			AND
			NOT i_xStop			AND
			NOT i_xEmergency	AND
			NOT i_xHold			THEN
			
			uiState := 10;
			
		END_IF
		
	10:	// Move Table to Pickup Position
		
		GVL_Actuators.g_xMoveTable := TRUE;
		IF GVL_Sensors.g_xTablePickupPositionSensor THEN
			
			GVL_Actuators.g_xMoveTable	:= FALSE;
			uiState						:= 20;
			
		END_IF
		
	20:	// Wait for Product
		
		IF GVL_Sensors.g_xProductOnTableEntry THEN
			
			uiState := 30;
			
		END_IF
		
	30:	// Wait for Color Read
		
		tonGenericTimer.IN	:= TRUE;
		tonGenericTimer.PT	:= T#0.5S;
		IF tonGenericTimer.Q THEN
			
			tonGenericTimer.IN	:= FALSE;
			xColor				:= GVL_Sensors.g_xColorSensor;
			uiState				:= 40;
			
		END_IF
		
	40:	// Move Table
		
		GVL_Actuators.g_xTableGripper	:= TRUE;
		GVL_Actuators.g_xMoveTable		:= TRUE;
		
		IF	(NOT xColor AND GVL_Sensors.g_xTableRedDropPositionSensor)	OR
			(xColor AND GVL_Sensors.g_xTableBlueDropPositionSensor)		THEN
			
			GVL_Actuators.g_xMoveTable		:= FALSE;
			GVL_Actuators.g_xTableGripper	:= FALSE;
			uiState							:= 50;
			
		END_IF
		
	50:	// Wait for Product to Drop
		
		tonGenericTimer.IN	:= TRUE;
		tonGenericTimer.PT	:= T#0.5S;
		IF tonGenericTimer.Q THEN
			
			tonGenericTimer.IN	:= FALSE;
			uiState				:= 10;
			
		END_IF
		
	500:	// Hold State
		
		IF NOT i_xHold THEN
			
			uiState		:= uiHoldState;
			uiHoldState	:= 0;
			
		END_IF
		
	1000:	// Stopping State
		
		IF	GVL_Sensors.g_xTablePickupPositionSensor	OR
			GVL_Sensors.g_xTableBlueDropPositionSensor	OR
			GVL_Sensors.g_xTableRedDropPositionSensor	THEN
			
			uiState := 0;
			
		END_IF
	
ELSE
	
	uiState := 0;	// Unknown State: Back to 0
	
END_CASE

tonGenericTimer();



// --- Emergency Management ---

IF uiState <> UINT#0 AND i_xEmergency THEN
	
	uiState							:= 0;
	GVL_Actuators.g_xMoveTable		:= FALSE;
	GVL_Actuators.g_xTableGripper	:= FALSE;
	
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
	uiState <> UINT#40	AND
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
