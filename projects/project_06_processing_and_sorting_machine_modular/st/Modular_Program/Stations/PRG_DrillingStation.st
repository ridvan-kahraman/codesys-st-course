(*==============================================================================
	Name		: PRG_DrillingStation
	Brief		: Drilling Station Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 06
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Drilling Station Program

PROGRAM PRG_DrillingStation

VAR_INPUT
	
	// Station Commands
	i_xStart		: BOOL;	// Start Request (From PRG_MainProgramModular)
	i_xStop			: BOOL;	// Stop Request (From PRG_MainProgramModular)
	i_xHold			: BOOL;	// Hold Request (From PRG_MainProgramModular)
	i_xEmergency	: BOOL;	// Emergency Stop Pressed (From StationCall_Action, TRUE = Stop)
	
END_VAR

VAR_OUTPUT
	
	// Station Status
	o_eStationState	: EN_StationState;	// Station State (Read by PRG_MainProgramModular)
	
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
		
		GVL_Actuators.g_xDrillActuation		:= FALSE;
		GVL_Actuators.g_xAirActuation		:= FALSE;
		tonDrillingTimer.IN					:= FALSE;
		IF	i_xStart			AND
			NOT i_xStop			AND
			NOT i_xEmergency	AND
			NOT i_xHold			THEN
			
			uiState := 10;
			
		END_IF
		
	10:	// Move Drill Up
		
		GVL_Actuators.g_xMoveDrillUp		:= TRUE;
		GVL_Actuators.g_xMoveDrillDown		:= FALSE;
		
		IF GVL_Sensors.g_xDrillTopSensor THEN
			
			GVL_Actuators.g_xMoveDrillUp		:= FALSE;
			GVL_Actuators.g_xMoveDrillDown		:= FALSE;
			uiState								:= 20;
			
		END_IF
		
	20:	// Wait for Product
		
		IF GVL_Sensors.g_xProductOnDrillingStation THEN
			
			uiState := 30;
			
		END_IF
		
	30:	// Start Drill and Move Drill Down
		
		GVL_Actuators.g_xDrillActuation		:= TRUE;
		GVL_Actuators.g_xMoveDrillUp		:= FALSE;
		GVL_Actuators.g_xMoveDrillDown		:= TRUE;
		
		IF GVL_Sensors.g_xDrillBottomSensor THEN
			
			GVL_Actuators.g_xMoveDrillUp		:= FALSE;
			GVL_Actuators.g_xMoveDrillDown		:= FALSE;
			uiState								:= 40;
			
		END_IF
		
	40:	// Wait for Drilling
		
		tonDrillingTimer.IN	:= TRUE;
		tonDrillingTimer.PT	:= T#2S;
		IF tonDrillingTimer.Q THEN
			
			tonDrillingTimer.IN				:= FALSE;
			GVL_Actuators.g_xDrillActuation	:= FALSE;
			uiState							:= 50;
			
		END_IF
		
	50:	// Move Drill Up
		
		GVL_Actuators.g_xMoveDrillUp		:= TRUE;
		GVL_Actuators.g_xMoveDrillDown		:= FALSE;
		
		IF GVL_Sensors.g_xDrillTopSensor THEN
			
			GVL_Actuators.g_xMoveDrillUp		:= FALSE;
			GVL_Actuators.g_xMoveDrillDown		:= FALSE;
			uiState								:= 60;
			
		END_IF
		
	60:	// Wait for Table Ready
		
		IF NOT GVL_Sensors.g_xProductOnTableEntry THEN
			
			uiState := 70;
			
		END_IF
		
	70:	// Move Product With Air
		
		GVL_Actuators.g_xAirActuation := TRUE;
		IF GVL_Sensors.g_xProductOnTableEntry THEN
			
			GVL_Actuators.g_xAirActuation	:= FALSE;
			uiState							:= 20;
			
		END_IF
		
	500:	// Hold State
		
		IF NOT i_xHold THEN
			
			uiState		:= uiHoldState;
			uiHoldState	:= 0;
			
		END_IF
		
	1000:	// Stopping State
		
		IF	GVL_Sensors.g_xDrillTopSensor		OR
			GVL_Sensors.g_xDrillBottomSensor	THEN
			
			GVL_Actuators.g_xMoveDrillUp		:= FALSE;
			GVL_Actuators.g_xMoveDrillDown		:= FALSE;
			uiState								:= 0;
			
		END_IF
	
ELSE
	
	uiState := 0;	// Unknown State: Back to 0
	
END_CASE

tonDrillingTimer();



// --- Emergency Management ---

IF uiState <> UINT#0 AND i_xEmergency THEN
	
	uiState								:= 0;
	GVL_Actuators.g_xMoveDrillUp		:= FALSE;
	GVL_Actuators.g_xMoveDrillDown		:= FALSE;
	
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
	uiState <> UINT#70	AND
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
