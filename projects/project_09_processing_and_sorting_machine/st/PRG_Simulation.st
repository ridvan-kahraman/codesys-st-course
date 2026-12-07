(*******************************************************************************
* Name		: PRG_Simulation
* Project	: Codesys Course Project 09
* Brief		: Simulation Program
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Simulation Program

PROGRAM PRG_Simulation

VAR
	
	// New Product Timer
	tonNewProduct	: TON;				// New Product
	tNewProduct		: TIME := T#2S;		// New Product
	
	// Drill Timer
	tonDrill	: TON;				// Drill
	tDrill		: TIME := T#1.5S;	// Drill
	xNewProduct	: BOOL;				// New Product
	
	// Product Colors per Station
	xProductOnPistonColor	: BOOL;				// Product on Piston Color
	xProductOnLeverColor	: BOOL;				// Product on Lever Color
	xProductOnElevatorColor	: BOOL;				// Product on Elevator Color
	xProductOnAirColor		: BOOL;				// Product on Air Color
	xProductOnAirDrilled	: BOOL;				// Product on Air Drilled
	xProductOnTableColor	: BOOL;				// Product on Table Color
	xProductOnTableDrilled	: BOOL;				// Product on Table Drilled
	
	// Product Presence per Station
	xProductOnPiston	: BOOL;				// Product on Piston
	xProductOnLever		: BOOL;				// Product on Lever
	xProductOnElevator	: BOOL;				// Product on Elevator
	xProductOnAir		: BOOL;				// Product on Air
	xProductOnTable		: BOOL;				// Product on Table
	
	// Simulated Piston
	xPistonForward				: BOOL;				// Piston Forward
	xPistonBackward				: BOOL;				// Piston Backward
	lrPistonPosition			: LREAL;			// Piston Position
	lrProductOnPistonPosition	: LREAL;			// Product on Piston Position
	
	// Simulated Lever
	xLeverForward	: BOOL;				// Lever Forward
	xLeverBackward	: BOOL;				// Lever Backward
	lrLeverPosition	: LREAL;			// Lever Position
	xLeverGripper	: BOOL;				// Lever Gripper
	
	// Simulated Elevator
	xElevatorForward	: BOOL;				// Elevator Forward
	xElevatorBackward	: BOOL;				// Elevator Backward
	lrElevatorPosition	: LREAL;			// Elevator Position
	
	// Simulated Drill
	xDrillingForward	: BOOL;				// Drilling Forward
	xDrillingBackward	: BOOL;				// Drilling Backward
	lrDrillingPosition	: LREAL;			// Drilling Position
	
	// Simulated Air Actuator
	xAirForward				: BOOL;				// Air Forward
	lrAirPosition			: LREAL;			// Air Position
	lrProductOnAirPosition	: LREAL;			// Product on Air Position
	
	// Simulated Rotating Table
	xTableForward	: BOOL;				// Table Forward
	lrTablePosition	: LREAL;			// Table Position
	xTableGripper	: BOOL;				// Table Gripper
	
	// Drill Motor and Product Count
	xDrillingActuator	: BOOL;				// Drilling Actuator
	uiProductCounter	: UINT;				// Product Counter
	
	// Clear Command
	xClearProducts							: BOOL;				// Clear Products
	
	// Actuator Force Variables
	
	// Actuator Force Commands (Fault Tests)
	xMovePistonForwardForceFALSE	: BOOL;				// Move Piston Forward Force FALSE
	xMovePistonForwardForceTRUE		: BOOL;				// Move Piston Forward Force TRUE
	xLeverGripperForceFALSE			: BOOL;				// Lever Gripper Force FALSE
	xLeverGripperForceTRUE			: BOOL;				// Lever Gripper Force TRUE
	xMoveLeverRightForceFALSE		: BOOL;				// Move Lever Right Force FALSE
	xMoveLeverRightForceTRUE		: BOOL;				// Move Lever Right Force TRUE
	xMoveElevatorUpForceFALSE		: BOOL;				// Move Elevator Up Force FALSE
	xMoveElevatorUpForceTRUE		: BOOL;				// Move Elevator Up Force TRUE
	xMoveElevatorDownForceFALSE		: BOOL;				// Move Elevator Down Force FALSE
	xMoveElevatorDownForceTRUE		: BOOL;				// Move Elevator Down Force TRUE
	xMoveDrillUpForceFALSE			: BOOL;				// Move Drill Up Force FALSE
	xMoveDrillUpForceTRUE			: BOOL;				// Move Drill Up Force TRUE
	xMoveDrillDownForceFALSE		: BOOL;				// Move Drill Down Force FALSE
	xMoveDrillDownForceTRUE			: BOOL;				// Move Drill Down Force TRUE
	xDrillActuationForceFALSE		: BOOL;				// Drill Actuation Force FALSE
	xDrillActuationForceTRUE		: BOOL;				// Drill Actuation Force TRUE
	xAirActuationForceFALSE			: BOOL;				// Air Actuation Force FALSE
	xAirActuationForceTRUE			: BOOL;				// Air Actuation Force TRUE
	xMoveTableForceFALSE			: BOOL;				// Move Table Force FALSE
	xMoveTableForceTRUE				: BOOL;				// Move Table Force TRUE
	xTableGripperForceFALSE			: BOOL;				// Table Gripper Force FALSE
	xTableGripperForceTRUE			: BOOL;				// Table Gripper Force TRUE
	
	// Sensor Force Variables
	
	// Sensor Force Commands (Fault Tests)
	xPistonStartPositionSensorForceTRUE		: BOOL;				// Piston Start Position Sensor Force TRUE
	xPistonStartPositionSensorForceFALSE	: BOOL;				// Piston Start Position Sensor Force FALSE
	xProductForLeverPickupForceTRUE			: BOOL;				// Product for Lever Pickup Force TRUE
	xProductForLeverPickupForceFALSE		: BOOL;				// Product for Lever Pickup Force FALSE
	xLeverLeftPositionSensorForceTRUE		: BOOL;				// Lever Left Position Sensor Force TRUE
	xLeverLeftPositionSensorForceFALSE		: BOOL;				// Lever Left Position Sensor Force FALSE
	xLeverRightPositionSensorForceTRUE		: BOOL;				// Lever Right Position Sensor Force TRUE
	xLeverRightPositionSensorForceFALSE		: BOOL;				// Lever Right Position Sensor Force FALSE
	xProductOnElevatorForceTRUE				: BOOL;				// Product on Elevator Force TRUE
	xProductOnElevatorForceFALSE			: BOOL;				// Product on Elevator Force FALSE
	xElevatorBottomSensorForceTRUE			: BOOL;				// Elevator Bottom Sensor Force TRUE
	xElevatorBottomSensorForceFALSE			: BOOL;				// Elevator Bottom Sensor Force FALSE
	xElevatorTopSensorForceTRUE				: BOOL;				// Elevator Top Sensor Force TRUE
	xElevatorTopSensorForceFALSE			: BOOL;				// Elevator Top Sensor Force FALSE
	xDrillBottomSensorForceTRUE				: BOOL;				// Drill Bottom Sensor Force TRUE
	xDrillBottomSensorForceFALSE			: BOOL;				// Drill Bottom Sensor Force FALSE
	xDrillTopSensorForceTRUE				: BOOL;				// Drill Top Sensor Force TRUE
	xDrillTopSensorForceFALSE				: BOOL;				// Drill Top Sensor Force FALSE
	xProductOnDrillingStationForceTRUE		: BOOL;				// Product on Drilling Station Force TRUE
	xProductOnDrillingStationForceFALSE		: BOOL;				// Product on Drilling Station Force FALSE
	xProductOnTableEntryForceTRUE			: BOOL;				// Product on Table Entry Force TRUE
	xProductOnTableEntryForceFALSE			: BOOL;				// Product on Table Entry Force FALSE
	xTablePickupPositionSensorForceTRUE		: BOOL;				// Table Pickup Position Sensor Force TRUE
	xTablePickupPositionSensorForceFALSE	: BOOL;				// Table Pickup Position Sensor Force FALSE
	xTableBlueDropPositionSensorForceTRUE	: BOOL;				// Table Blue Drop Position Sensor Force TRUE
	xTableBlueDropPositionSensorForceFALSE	: BOOL;				// Table Blue Drop Position Sensor Force FALSE
	xTableRedDropPositionSensorForceTRUE	: BOOL;				// Table Red Drop Position Sensor Force TRUE
	xTableRedDropPositionSensorForceFALSE	: BOOL;				// Table Red Drop Position Sensor Force FALSE
	
END_VAR

VAR CONSTANT
	
	// Piston Travel
	c_lrPistonLowerLimit	: LREAL := 0;	// Piston Lower Limit
	c_lrPistonUpperLimit	: LREAL := 170;	// Piston Upper Limit
	c_lrPistonIncrement		: LREAL := 1;	// Piston Increment
	
	// Lever Travel
	c_lrLeverLowerLimit				: LREAL := 0;	// Lever Lower Limit
	c_lrLeverUpperLimit				: LREAL := 180;	// Lever Upper Limit
	c_lrLeverObstructionPosition	: LREAL := 140;	// Lever Obstruction Position
	c_lrLeverIncrement				: LREAL := 1;	// Lever Increment
	
	// Elevator Travel
	c_lrElevatorLowerLimit	: LREAL := 0;	// Elevator Lower Limit
	c_lrElevatorUpperLimit	: LREAL := 280;	// Elevator Upper Limit
	c_lrElevatorIncrement	: LREAL := 2;	// Elevator Increment
	
	// Drill Travel
	c_lrDrillingLowerLimit	: LREAL := 0;	// Drilling Lower Limit
	c_lrDrillingUpperLimit	: LREAL := 80;	// Drilling Upper Limit
	c_lrDrillingIncrement	: LREAL := 1;	// Drilling Increment
	
	// Air Actuator Travel
	c_lrAirLowerLimit	: LREAL := 0;	// Air Lower Limit
	c_lrAirUpperLimit	: LREAL := 280;	// Air Upper Limit
	c_lrAirIncrement	: LREAL := 5;	// Air Increment
	
	// Rotating Table Travel
	c_lrTableIncrement				: LREAL := 1.2;	// Table Increment
	
END_VAR


// --- Actuator Forces ---

IF xMovePistonForwardForceTRUE THEN
	
	GVL_Actuators.g_xMovePistonForward := TRUE;
	
ELSIF xMovePistonForwardForceFALSE THEN
	
	GVL_Actuators.g_xMovePistonForward := FALSE;
	
END_IF

IF xLeverGripperForceTRUE THEN
	
	GVL_Actuators.g_xLeverGripper := TRUE;
	
ELSIF xLeverGripperForceFALSE THEN
	
	GVL_Actuators.g_xLeverGripper := FALSE;
	
END_IF

IF xMoveLeverRightForceTRUE THEN
	
	GVL_Actuators.g_xMoveLeverRight := TRUE;
	
ELSIF xMoveLeverRightForceFALSE THEN
	
	GVL_Actuators.g_xMoveLeverRight := FALSE;
	
END_IF

IF xMoveElevatorUpForceTRUE THEN
	
	GVL_Actuators.g_xMoveElevatorUp := TRUE;
	
ELSIF xMoveElevatorUpForceFALSE THEN
	
	GVL_Actuators.g_xMoveElevatorUp := FALSE;
	
END_IF

IF xMoveElevatorDownForceTRUE THEN
	
	GVL_Actuators.g_xMoveElevatorDown := TRUE;
	
ELSIF xMoveElevatorDownForceFALSE THEN
	
	GVL_Actuators.g_xMoveElevatorDown := FALSE;
	
END_IF

IF xMoveDrillUpForceTRUE THEN
	
	GVL_Actuators.g_xMoveDrillUp := TRUE;
	
ELSIF xMoveDrillUpForceFALSE THEN
	
	GVL_Actuators.g_xMoveDrillUp := FALSE;
	
END_IF

IF xMoveDrillDownForceTRUE THEN
	
	GVL_Actuators.g_xMoveDrillDown := TRUE;
	
ELSIF xMoveDrillDownForceFALSE THEN
	
	GVL_Actuators.g_xMoveDrillDown := FALSE;
	
END_IF

IF xDrillActuationForceTRUE THEN
	
	GVL_Actuators.g_xDrillActuation := TRUE;
	
ELSIF xDrillActuationForceFALSE THEN
	
	GVL_Actuators.g_xDrillActuation := FALSE;
	
END_IF

IF xAirActuationForceTRUE THEN
	
	GVL_Actuators.g_xAirActuation := TRUE;
	
ELSIF xAirActuationForceFALSE THEN
	
	GVL_Actuators.g_xAirActuation := FALSE;
	
END_IF

IF xMoveTableForceTRUE THEN
	
	GVL_Actuators.g_xMoveTable := TRUE;
	
ELSIF xMoveTableForceFALSE THEN
	
	GVL_Actuators.g_xMoveTable := FALSE;
	
END_IF

IF xTableGripperForceTRUE THEN
	
	GVL_Actuators.g_xTableGripper := TRUE;
	
ELSIF xTableGripperForceFALSE THEN
	
	GVL_Actuators.g_xTableGripper := FALSE;
	
END_IF



// --- Sensors Mapping ---

GVL_Sensors.g_xPistonStartPositionSensor	:= lrPistonPosition <= c_lrPistonLowerLimit;
GVL_Sensors.g_xProductOnPistonStartSensor	:= lrProductOnPistonPosition <= c_lrPistonLowerLimit AND xProductOnPiston;
GVL_Sensors.g_xProductForLeverPickup		:=
	(xProductOnPiston AND lrProductOnPistonPosition = c_lrPistonUpperLimit)	OR
	(xProductOnLever AND lrLeverPosition = c_lrLeverLowerLimit);
GVL_Sensors.g_xLeverLeftPositionSensor		:= lrLeverPosition <= c_lrLeverLowerLimit;
GVL_Sensors.g_xLeverRightPositionSensor		:= lrLeverPosition >= c_lrLeverUpperLimit;
GVL_Sensors.g_xElevatorBottomSensor			:= lrElevatorPosition <= c_lrElevatorLowerLimit;
GVL_Sensors.g_xElevatorTopSensor			:= lrElevatorPosition >= c_lrElevatorUpperLimit;
GVL_Sensors.g_xDrillTopSensor				:= lrDrillingPosition <= c_lrDrillingLowerLimit;
GVL_Sensors.g_xDrillBottomSensor			:= lrDrillingPosition >= c_lrDrillingUpperLimit;



// --- Actuators Mapping ---

xPistonForward	:= GVL_Actuators.g_xMovePistonForward;
xPistonBackward	:= NOT GVL_Actuators.g_xMovePistonForward;

xLeverForward		:= GVL_Actuators.g_xMoveLeverRight;
xLeverBackward		:= NOT GVL_Actuators.g_xMoveLeverRight;
xLeverGripper		:= GVL_Actuators.g_xLeverGripper;

xElevatorForward	:= GVL_Actuators.g_xMoveElevatorUp;
xElevatorBackward	:= GVL_Actuators.g_xMoveElevatorDown;

xDrillingForward	:= GVL_Actuators.g_xMoveDrillDown;
xDrillingBackward	:= GVL_Actuators.g_xMoveDrillUp;
xDrillingActuator	:= GVL_Actuators.g_xDrillActuation;

xAirForward := GVL_Actuators.g_xAirActuation;

xTableGripper	:= GVL_Actuators.g_xTableGripper;
xTableForward	:= GVL_Actuators.g_xMoveTable;

IF GVL_Buttons.g_xStartButton AND NOT GVL_Actuators.g_xProductsInfeedEnable THEN
	
	xClearProducts := TRUE;
	
END_IF



// --- New Product ---

tonNewProduct(
	IN	:=	lrPistonPosition <= c_lrPistonLowerLimit	AND
			NOT xProductOnPiston						AND
			GVL_Actuators.g_xProductsInfeedEnable,
	PT	:= tNewProduct,
	Q	=> xNewProduct);

IF	xNewProduct									AND
	lrPistonPosition <= c_lrPistonLowerLimit	AND
	NOT xProductOnPiston						THEN
	
	xProductOnPiston			:= TRUE;
	lrProductOnPistonPosition	:= 0;
	xProductOnPistonColor		:= (GetDateTime()/ULINT#1000*GetDateTime()/ULINT#100*GetDateTime()/ULINT#10) MOD ULINT#2 = ULINT#0;
	
END_IF



// --- Piston Movement ---

IF xPistonForward AND lrPistonPosition < c_lrPistonUpperLimit THEN
	
	lrPistonPosition := lrPistonPosition + c_lrPistonIncrement;
	IF ABS(lrPistonPosition - lrProductOnPistonPosition) <= c_lrPistonIncrement THEN
		
		lrProductOnPistonPosition := lrPistonPosition;
		
	END_IF
	
END_IF
IF xPistonBackward AND lrPistonPosition > c_lrPistonLowerLimit THEN
	
	lrPistonPosition := lrPistonPosition - c_lrPistonIncrement;
	
END_IF



// --- Piston to Lever Transition ---

IF	xProductOnPiston									AND
	NOT xProductOnLever									AND
	lrProductOnPistonPosition = c_lrPistonUpperLimit	AND
	lrLeverPosition = c_lrLeverLowerLimit				AND
	xLeverGripper										THEN
	
	xProductOnPiston		:= FALSE;
	xProductOnLever			:= TRUE;
	xProductOnLeverColor	:= xProductOnPistonColor;
	
END_IF



// --- Lever Movement ---

IF xLeverForward AND lrLeverPosition < c_lrLeverUpperLimit THEN
	
	lrLeverPosition := lrLeverPosition + c_lrLeverIncrement;
	
ELSIF xLeverBackward AND lrLeverPosition > c_lrLeverLowerLimit THEN
	
	lrLeverPosition := lrLeverPosition - c_lrLeverIncrement;
	
END_IF



// --- Lever to Elevator Transition ---

IF	xProductOnLever										AND
	NOT xProductOnElevator								AND
	lrLeverPosition >= c_lrLeverUpperLimit-LREAL#2.0	AND
	lrElevatorPosition = c_lrElevatorLowerLimit			AND
	NOT xLeverGripper									THEN
	
	xProductOnLever			:= FALSE;
	xProductOnElevator		:= TRUE;
	xProductOnElevatorColor	:= xProductOnLeverColor;
	
ELSIF xProductOnLever AND NOT xLeverGripper THEN
	
	xProductOnLever := FALSE;
	
END_IF



// --- Elevator Movement ---

IF	xElevatorForward								AND
	lrElevatorPosition < c_lrElevatorUpperLimit		AND
	lrLeverPosition <= c_lrLeverObstructionPosition	THEN
	
	lrElevatorPosition := lrElevatorPosition + c_lrElevatorIncrement;
	
ELSIF	xElevatorBackward								AND
		lrElevatorPosition > c_lrElevatorLowerLimit		AND
		lrLeverPosition <= c_lrLeverObstructionPosition	THEN
	
	lrElevatorPosition := lrElevatorPosition - c_lrElevatorIncrement;
	
END_IF



// --- Elevator to Air Transition ---

IF	xProductOnElevator										AND
	NOT xProductOnAir										AND
	lrElevatorPosition >= c_lrElevatorUpperLimit-LREAL#2.0	AND
	lrAirPosition = c_lrAirLowerLimit						THEN
	
	xProductOnElevator		:= FALSE;
	xProductOnAir			:= TRUE;
	lrProductOnAirPosition	:= 0;
	xProductOnAirColor		:= xProductOnElevatorColor;
	
END_IF

// Drilling Movement
IF xDrillingForward AND lrDrillingPosition < c_lrDrillingUpperLimit THEN
	
	lrDrillingPosition := lrDrillingPosition + c_lrDrillingIncrement;
	
END_IF

IF xDrillingBackward AND lrDrillingPosition > c_lrDrillingLowerLimit THEN
	
	lrDrillingPosition := lrDrillingPosition - c_lrDrillingIncrement;
	
END_IF



// --- Drilling Simulation ---

tonDrill(
	IN	:=	lrDrillingPosition >= c_lrDrillingUpperLimit	AND
			xDrillingActuator								AND
			xProductOnAir,
	PT	:= tDrill);

IF tonDrill.Q THEN
	
	xProductOnAirDrilled := TRUE;
	
END_IF



// --- Air Movement ---

IF xAirForward AND lrProductOnAirPosition < c_lrAirUpperLimit THEN
	
	lrProductOnAirPosition := lrProductOnAirPosition + LREAL#1.0;
	
END_IF



// --- Air to Table Transition ---

IF	xProductOnAir														AND
	NOT xProductOnTable													AND
	lrProductOnAirPosition >= c_lrAirUpperLimit -LREAL#2.0				AND
	(lrTablePosition <= LREAL#5.0 OR lrTablePosition >= LREAL#355.0)	AND
	xTableGripper														THEN
	
	xProductOnTable			:= TRUE;
	xProductOnAir			:= FALSE;
	xProductOnTableColor	:= xProductOnAirColor;
	xProductOnTableDrilled	:= xProductOnAirDrilled;
	xProductOnAirDrilled	:= FALSE;
	
END_IF



// --- Table Movement ---

IF xTableForward THEN
	
	lrTablePosition := lrTablePosition + c_lrTableIncrement;
	IF lrTablePosition > LREAL#360.0 THEN
		
		lrTablePosition := lrTablePosition - LREAL#360.0;
		
	ELSIF lrTablePosition < LREAL#0.0 THEN
		
		lrTablePosition := lrTablePosition + LREAL#360.0;
		
	END_IF
	
END_IF

IF xProductOnTable AND NOT xTableGripper THEN
	
	xProductOnTable			:= FALSE;
	xProductOnTableDrilled	:= FALSE;
	
END_IF

GVL_Sensors.g_xProductOnDrillingStation		:= xProductOnAir AND lrProductOnAirPosition <= c_lrAirLowerLimit;
GVL_Sensors.g_xProductOnElevator			:= xProductOnElevator;
GVL_Sensors.g_xProductOnTableEntry			:=
	(xProductOnAir AND (lrProductOnAirPosition >= c_lrAirUpperLimit -LREAL#1.0))	OR
	(xProductOnTable AND (lrTablePosition <= LREAL#4.0 OR lrTablePosition >= LREAL#356.0));
GVL_Sensors.g_xTablePickupPositionSensor	:= lrTablePosition <= LREAL#1.0 OR lrTablePosition >= LREAL#359.0;
GVL_Sensors.g_xTableBlueDropPositionSensor	:= lrTablePosition >= LREAL#118.0 AND lrTablePosition <= LREAL#122.0;
GVL_Sensors.g_xTableRedDropPositionSensor	:= lrTablePosition >= LREAL#238.0 AND lrTablePosition <= LREAL#242.0;

IF	xProductOnAir											AND
	lrProductOnAirPosition >= c_lrAirUpperLimit - LREAL#4.0	THEN
	
	GVL_Sensors.g_xColorSensor := xProductOnAirColor;
	
ELSIF (xProductOnTable AND GVL_Sensors.g_xTablePickupPositionSensor) THEN
	
	GVL_Sensors.g_xColorSensor := xProductOnTableColor;
	
ELSE
	
	GVL_Sensors.g_xColorSensor := FALSE;
	
END_IF

IF xClearProducts THEN
	
	xProductOnPiston		:= FALSE;
	xProductOnLever			:= FALSE;
	xProductOnElevator		:= FALSE;
	xProductOnAir			:= FALSE;
	xProductOnTable			:= FALSE;
	xProductOnAirDrilled	:= FALSE;
	xProductOnTableDrilled	:= FALSE;
	xClearProducts			:= FALSE;
	
END_IF



// --- Sensor Forces ---

IF xPistonStartPositionSensorForceTRUE THEN
	
	GVL_Sensors.g_xPistonStartPositionSensor := TRUE;
	
ELSIF xPistonStartPositionSensorForceFALSE THEN
	
	GVL_Sensors.g_xPistonStartPositionSensor := FALSE;
	
END_IF

IF xProductForLeverPickupForceTRUE THEN
	
	GVL_Sensors.g_xProductForLeverPickup := TRUE;
	
ELSIF xProductForLeverPickupForceFALSE THEN
	
	GVL_Sensors.g_xProductForLeverPickup := FALSE;
	
END_IF

IF xLeverLeftPositionSensorForceTRUE THEN
	
	GVL_Sensors.g_xLeverLeftPositionSensor := TRUE;
	
ELSIF xLeverLeftPositionSensorForceFALSE THEN
	
	GVL_Sensors.g_xLeverLeftPositionSensor := FALSE;
	
END_IF

IF xLeverRightPositionSensorForceTRUE THEN
	
	GVL_Sensors.g_xLeverRightPositionSensor := TRUE;
	
ELSIF xLeverRightPositionSensorForceFALSE THEN
	
	GVL_Sensors.g_xLeverRightPositionSensor := FALSE;
	
END_IF

IF xProductOnElevatorForceTRUE THEN
	
	GVL_Sensors.g_xProductOnElevator := TRUE;
	
ELSIF xProductOnElevatorForceFALSE THEN
	
	GVL_Sensors.g_xProductOnElevator := FALSE;
	
END_IF

IF xElevatorBottomSensorForceTRUE THEN
	
	GVL_Sensors.g_xElevatorBottomSensor := TRUE;
	
ELSIF xElevatorBottomSensorForceFALSE THEN
	
	GVL_Sensors.g_xElevatorBottomSensor := FALSE;
	
END_IF

IF xElevatorTopSensorForceTRUE THEN
	
	GVL_Sensors.g_xElevatorTopSensor := TRUE;
	
ELSIF xElevatorTopSensorForceFALSE THEN
	
	GVL_Sensors.g_xElevatorTopSensor := FALSE;
	
END_IF

IF xDrillBottomSensorForceTRUE THEN
	
	GVL_Sensors.g_xDrillBottomSensor := TRUE;
	
ELSIF xDrillBottomSensorForceFALSE THEN
	
	GVL_Sensors.g_xDrillBottomSensor := FALSE;
	
END_IF

IF xDrillTopSensorForceTRUE THEN
	
	GVL_Sensors.g_xDrillTopSensor := TRUE;
	
ELSIF xDrillTopSensorForceFALSE THEN
	
	GVL_Sensors.g_xDrillTopSensor := FALSE;
	
END_IF

IF xProductOnDrillingStationForceTRUE THEN
	
	GVL_Sensors.g_xProductOnDrillingStation := TRUE;
	
ELSIF xProductOnDrillingStationForceFALSE THEN
	
	GVL_Sensors.g_xProductOnDrillingStation := FALSE;
	
END_IF

IF xProductOnTableEntryForceTRUE THEN
	
	GVL_Sensors.g_xProductOnTableEntry := TRUE;
	
ELSIF xProductOnTableEntryForceFALSE THEN
	
	GVL_Sensors.g_xProductOnTableEntry := FALSE;
	
END_IF

IF xTablePickupPositionSensorForceTRUE THEN
	
	GVL_Sensors.g_xTablePickupPositionSensor := TRUE;
	
ELSIF xTablePickupPositionSensorForceFALSE THEN
	
	GVL_Sensors.g_xTablePickupPositionSensor := FALSE;
	
END_IF

IF xTableBlueDropPositionSensorForceTRUE THEN
	
	GVL_Sensors.g_xTableBlueDropPositionSensor := TRUE;
	
ELSIF xTableBlueDropPositionSensorForceFALSE THEN
	
	GVL_Sensors.g_xTableBlueDropPositionSensor := FALSE;
	
END_IF

IF xTableRedDropPositionSensorForceTRUE THEN
	
	GVL_Sensors.g_xTableRedDropPositionSensor := TRUE;
	
ELSIF xTableRedDropPositionSensorForceFALSE THEN
	
	GVL_Sensors.g_xTableRedDropPositionSensor := FALSE;
	
END_IF
