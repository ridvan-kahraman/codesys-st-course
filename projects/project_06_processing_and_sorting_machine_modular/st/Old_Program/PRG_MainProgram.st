(*==============================================================================
	Name		: PRG_MainProgram
	Brief		: Main Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 06
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Main Program

PROGRAM PRG_MainProgram

VAR
	
	// Machine Sequence
	uiState			: UINT;	// Sequence Step (CASE Step Number, 0 = Idle)
	xMachineHomed	: BOOL;	// All Actuators In Home Position
	tonGenericTimer	: TON;	// Step Timer Shared by the Sequence Steps
	xProductColor	: BOOL;	// Color of the Product on the Table (TRUE = Blue)
	uiHoldState		: UINT;	// Step to Resume After A Hold
	xHoldRequest	: BOOL;	// Hold Requested (Taken at the Next Step That Can Hold)
	
END_VAR


// --- Main Logic ---

CASE uiState OF
	
	0:	// Machine Not Running
		
		GVL_Actuators.g_xProductsInfeedEnable	:= FALSE;
		GVL_Actuators.g_xMovePistonForward		:= FALSE;
		GVL_Actuators.g_xMoveLeverRight			:= FALSE;
		GVL_Actuators.g_xLeverGripper			:= FALSE;
		GVL_Actuators.g_xMoveElevatorUp			:= FALSE;
		GVL_Actuators.g_xMoveElevatorDown		:= FALSE;
		GVL_Actuators.g_xMoveDrillUp			:= FALSE;
		GVL_Actuators.g_xMoveDrillDown			:= FALSE;
		GVL_Actuators.g_xDrillActuation			:= FALSE;
		GVL_Actuators.g_xAirActuation			:= FALSE;
		GVL_Actuators.g_xMoveTable				:= FALSE;
		GVL_Actuators.g_xTableGripper			:= FALSE;
		xHoldRequest							:= FALSE;
		
		IF	GVL_Buttons.g_xStartButton			AND
			NOT GVL_Buttons.g_xEmergencyButton	AND
			NOT GVL_Buttons.g_xStopButton		AND
			NOT GVL_Buttons.g_xHoldButton		THEN
			
			uiState := 10;
			
		END_IF
		
	10:	// Machine Homing
		
		xMachineHomed :=
			GVL_Sensors.g_xPistonStartPositionSensor	AND
			GVL_Sensors.g_xLeverLeftPositionSensor		AND
			GVL_Sensors.g_xElevatorBottomSensor			AND
			GVL_Sensors.g_xDrillTopSensor				AND
			GVL_Sensors.g_xTablePickupPositionSensor;
		
		GVL_Actuators.g_xProductsInfeedEnable	:= FALSE;
		GVL_Actuators.g_xLeverGripper			:= FALSE;
		GVL_Actuators.g_xDrillActuation			:= FALSE;
		GVL_Actuators.g_xAirActuation			:= FALSE;
		
		IF xMachineHomed THEN
			
			uiState := 20;
			
		ELSE
			
			// Homing Piston
			IF NOT GVL_Sensors.g_xPistonStartPositionSensor THEN
				
				GVL_Actuators.g_xMovePistonForward := FALSE;
				
			END_IF
			
			// Homing Lever
			IF NOT GVL_Sensors.g_xLeverLeftPositionSensor THEN
				
				GVL_Actuators.g_xMoveLeverRight := FALSE;
				
			END_IF
			
			// Homing Elevator
			IF	GVL_Sensors.g_xLeverLeftPositionSensor	AND
				NOT GVL_Sensors.g_xElevatorBottomSensor	THEN
				
				GVL_Actuators.g_xMoveElevatorUp		:= FALSE;
				GVL_Actuators.g_xMoveElevatorDown	:= TRUE;
				
			ELSE
				
				GVL_Actuators.g_xMoveElevatorUp		:= FALSE;
				GVL_Actuators.g_xMoveElevatorDown	:= FALSE;
				
			END_IF
			
			// Homing Drill
			IF NOT GVL_Sensors.g_xDrillTopSensor THEN
				
				GVL_Actuators.g_xMoveDrillUp		:= TRUE;
				GVL_Actuators.g_xMoveDrillDown		:= FALSE;
				
			ELSE
				
				GVL_Actuators.g_xMoveDrillUp		:= FALSE;
				GVL_Actuators.g_xMoveDrillDown		:= FALSE;
				
			END_IF
			
			// Homing Table
			IF NOT GVL_Sensors.g_xTablePickupPositionSensor THEN
				
				GVL_Actuators.g_xMoveTable := TRUE;
				
			ELSE
				
				GVL_Actuators.g_xMoveTable := FALSE;
				
			END_IF
			
		END_IF
		
	20:	// Wait for Product
		
		GVL_Actuators.g_xProductsInfeedEnable := TRUE;
		IF GVL_Sensors.g_xProductOnPistonStartSensor THEN
			
			uiState := 30;
			
		END_IF
		
	30:	// Move Piston
		
		GVL_Actuators.g_xMovePistonForward := TRUE;
		IF GVL_Sensors.g_xProductForLeverPickup THEN
			
			GVL_Actuators.g_xMovePistonForward	:= FALSE;
			uiState								:= 40;
			
		END_IF
		
	40:	// Start Lever Gripper and Move Lever Right
		
		GVL_Actuators.g_xLeverGripper		:= TRUE;
		GVL_Actuators.g_xMoveLeverRight		:= TRUE;
		IF GVL_Sensors.g_xLeverRightPositionSensor THEN
			
			GVL_Actuators.g_xLeverGripper	:= FALSE;
			uiState							:= 50;
			
		END_IF
		
	50:	// Move Lever Left
		
		GVL_Actuators.g_xMoveLeverRight := FALSE;
		IF GVL_Sensors.g_xLeverLeftPositionSensor THEN
			
			uiState := 60;
			
		END_IF
		
	60:	// Move Elevator Up
		
		GVL_Actuators.g_xMoveElevatorUp		:= TRUE;
		GVL_Actuators.g_xMoveElevatorDown	:= FALSE;
		IF GVL_Sensors.g_xElevatorTopSensor THEN
			
			GVL_Actuators.g_xMoveElevatorUp		:= FALSE;
			GVL_Actuators.g_xMoveElevatorDown	:= TRUE;
			uiState								:= 70;
			
		END_IF
		
	70:	// Move Elevator Down
		
		GVL_Actuators.g_xMoveElevatorUp		:= FALSE;
		GVL_Actuators.g_xMoveElevatorDown	:= TRUE;
		IF GVL_Sensors.g_xElevatorBottomSensor THEN
			
			GVL_Actuators.g_xMoveElevatorUp		:= FALSE;
			GVL_Actuators.g_xMoveElevatorDown	:= FALSE;
			uiState								:= 80;
			
		END_IF
		
	80:	// Move Drill Down and Activate Drill
		
		GVL_Actuators.g_xDrillActuation		:= TRUE;
		GVL_Actuators.g_xMoveDrillUp		:= FALSE;
		GVL_Actuators.g_xMoveDrillDown		:= TRUE;
		IF GVL_Sensors.g_xDrillBottomSensor THEN
			
			GVL_Actuators.g_xMoveDrillUp		:= FALSE;
			GVL_Actuators.g_xMoveDrillDown		:= FALSE;
			uiState								:= 90;
			
		END_IF
		
	90:	// Wait for Drill
		
		tonGenericTimer.IN	:= TRUE;
		tonGenericTimer.PT	:= T#2S;
		IF tonGenericTimer.Q THEN
			
			tonGenericTimer.IN				:= FALSE;
			GVL_Actuators.g_xDrillActuation	:= FALSE;
			uiState							:= 100;
			
		END_IF
		
	100:	// Move Drill Up
		
		GVL_Actuators.g_xMoveDrillUp		:= TRUE;
		GVL_Actuators.g_xMoveDrillDown		:= FALSE;
		IF GVL_Sensors.g_xDrillTopSensor THEN
			
			GVL_Actuators.g_xMoveDrillUp		:= FALSE;
			GVL_Actuators.g_xMoveDrillDown		:= FALSE;
			uiState								:= 110;
			
		END_IF
		
	110:	// Move Product Forward With Air Actuation
		
		GVL_Actuators.g_xAirActuation := TRUE;
		IF GVL_Sensors.g_xProductOnTableEntry THEN
			
			GVL_Actuators.g_xAirActuation	:= FALSE;
			xProductColor					:= GVL_Sensors.g_xColorSensor;
			uiState							:= 120;
			
		END_IF
		
	120:	// Gripper for Product and Move Table
		
		GVL_Actuators.g_xTableGripper	:= TRUE;
		GVL_Actuators.g_xMoveTable		:= TRUE;
		IF	(NOT xProductColor AND GVL_Sensors.g_xTableRedDropPositionSensor)	OR
			(xProductColor AND GVL_Sensors.g_xTableBlueDropPositionSensor)		THEN
			
			GVL_Actuators.g_xMoveTable	:= FALSE;
			uiState						:= 130;
			
		END_IF
		
	130:	// Wait for Product to Drop
		
		GVL_Actuators.g_xTableGripper		:= FALSE;
		tonGenericTimer.IN					:= TRUE;
		tonGenericTimer.PT					:= T#0.5S;
		IF tonGenericTimer.Q THEN
			
			tonGenericTimer.IN	:= FALSE;
			uiState				:= 140;
			
		END_IF
		
	140:	// Move Table to Pickup Position
		
		GVL_Actuators.g_xMoveTable := TRUE;
		IF GVL_Sensors.g_xTablePickupPositionSensor THEN
			
			GVL_Actuators.g_xMoveTable	:= FALSE;
			uiState						:= 20;
			
		END_IF
		
	500:	// Hold State
		
		IF NOT GVL_Buttons.g_xHoldButton THEN
			
			uiState		:= uiHoldState;
			uiHoldState	:= 0;
			
		END_IF
		
	1000:	// Stop State
		
		// Product In Feed
		GVL_Actuators.g_xProductsInfeedEnable := FALSE;
		
		// Pistons
		GVL_Actuators.g_xMovePistonForward := FALSE;
		
		// Lever
		GVL_Actuators.g_xMoveLeverRight := FALSE;
		IF GVL_Sensors.g_xLeverLeftPositionSensor THEN
			
			GVL_Actuators.g_xLeverGripper := FALSE;
			
		END_IF
		
		// Elevator
		IF	GVL_Sensors.g_xLeverLeftPositionSensor	AND
			NOT GVL_Sensors.g_xElevatorBottomSensor	THEN
			
			GVL_Actuators.g_xMoveElevatorUp		:= FALSE;
			GVL_Actuators.g_xMoveElevatorDown	:= TRUE;
			
		ELSE
			
			GVL_Actuators.g_xMoveElevatorUp		:= FALSE;
			GVL_Actuators.g_xMoveElevatorDown	:= FALSE;
			
		END_IF
		
		// Drill
		GVL_Actuators.g_xDrillActuation := FALSE;
		IF NOT GVL_Sensors.g_xDrillTopSensor THEN
			
			GVL_Actuators.g_xMoveDrillUp		:= TRUE;
			GVL_Actuators.g_xMoveDrillDown		:= FALSE;
			
		ELSE
			
			GVL_Actuators.g_xMoveDrillUp		:= FALSE;
			GVL_Actuators.g_xMoveDrillDown		:= FALSE;
			
		END_IF
		
		// Air Actuation
		GVL_Actuators.g_xAirActuation := FALSE;
		
		// Table
		IF NOT GVL_Sensors.g_xTablePickupPositionSensor THEN
			
			GVL_Actuators.g_xMoveTable := TRUE;
			
		ELSE
			
			GVL_Actuators.g_xTableGripper	:= FALSE;
			GVL_Actuators.g_xMoveTable		:= FALSE;
			
		END_IF
		
		IF	GVL_Sensors.g_xPistonStartPositionSensor	AND
			GVL_Sensors.g_xLeverLeftPositionSensor		AND
			GVL_Sensors.g_xElevatorBottomSensor			AND
			GVL_Sensors.g_xDrillTopSensor				AND
			GVL_Sensors.g_xTablePickupPositionSensor	THEN
			
			uiState := 0;
			
		END_IF
	
ELSE
	
	uiState := 0;	// Unknown State: Back to 0
	
END_CASE

IF uiState <> UINT#0 AND GVL_Buttons.g_xStopButton THEN
	
	uiState := 1000;
	
END_IF

IF uiState <> UINT#0 AND GVL_Buttons.g_xEmergencyButton THEN
	
	uiState := 0;
	
END_IF

IF	uiState <> UINT#0			AND
	uiState <> UINT#500			AND
	uiState <> UINT#1000		AND
	GVL_Buttons.g_xHoldButton	THEN
	
	xHoldRequest := TRUE;
	
END_IF

IF	uiState <> UINT#80	AND
	uiState <> UINT#90	AND
	uiState <> UINT#110	AND
	uiState <> UINT#120	AND
	uiState <> UINT#500	AND
	xHoldRequest		THEN
	
	xHoldRequest	:= FALSE;
	uiHoldState		:= uiState;
	uiState			:= 500;
	
END_IF

tonGenericTimer();
