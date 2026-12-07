(*==============================================================================
	Name		: PRG_Simulation
	Brief		: Simulation Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Simulation Program

PROGRAM PRG_Simulation

VAR
	
	// New Product Timer
	tonNewProduct	: TON;			// Timer Between Two New Products on the Piston
	tNewProduct		: TIME := T#2S;	// Time Between Two New Products
	
	// Drill Timer
	tonDrill	: TON;				// Drilling Timer (Drill Down While the Motor Runs)
	tDrill		: TIME := T#1.5S;	// Time to Drill One Product
	xNewProduct	: BOOL;				// New Product Timer Done (Puts A Product on the Piston)
	
	// Product Colors Per Station
	xProductOnPistonColor	: BOOL;	// Color of the Product on the Piston (TRUE = Blue)
	xProductOnLeverColor	: BOOL;	// Color of the Product on the Lever (TRUE = Blue)
	xProductOnElevatorColor	: BOOL;	// Color of the Product on the Elevator (TRUE = Blue)
	xProductOnAirColor		: BOOL;	// Color of the Product at the Air Station (TRUE = Blue)
	xProductOnAirDrilled	: BOOL;	// Product at the Air Station Is Drilled
	xProductOnTableColor	: BOOL;	// Color of the Product on the Table (TRUE = Blue)
	xProductOnTableDrilled	: BOOL;	// Product on the Table Is Drilled
	
	// Product Presence Per Station
	xProductOnPiston	: BOOL;	// A Product Lies on the Piston
	xProductOnLever		: BOOL;	// The Lever Holds A Product
	xProductOnElevator	: BOOL;	// A Product Lies on the Elevator
	xProductOnAir		: BOOL;	// A Product Lies at the Air Station
	xProductOnTable		: BOOL;	// A Product Lies on the Table
	
	// Simulated Piston
	xPistonForward				: BOOL;		// Piston Moves Forward (From GVL_Actuators.g_xMovePistonForward)
	xPistonBackward				: BOOL;		// Piston Moves Back (Spring Return, NOT g_xMovePistonForward)
	lrPistonPosition			: LREAL;	// Piston Position (c_lrPistonLowerLimit..c_lrPistonUpperLimit)
	lrProductOnPistonPosition	: LREAL;	// Position of the Product Pushed by the Piston
	
	// Simulated Lever
	xLeverForward	: BOOL;		// Lever Moves Right (From GVL_Actuators.g_xMoveLeverRight)
	xLeverBackward	: BOOL;		// Lever Moves Left (Spring Return, NOT g_xMoveLeverRight)
	lrLeverPosition	: LREAL;	// Lever Position (c_lrLeverLowerLimit..c_lrLeverUpperLimit)
	xLeverGripper	: BOOL;		// Lever Gripper Closed (From GVL_Actuators.g_xLeverGripper)
	
	// Simulated Elevator
	xElevatorForward	: BOOL;		// Elevator Moves Up (From GVL_Actuators.g_xMoveElevatorUp)
	xElevatorBackward	: BOOL;		// Elevator Moves Down (From GVL_Actuators.g_xMoveElevatorDown)
	lrElevatorPosition	: LREAL;	// Elevator Position (c_lrElevatorLowerLimit..c_lrElevatorUpperLimit)
	
	// Simulated Drill
	xDrillingForward	: BOOL;		// Drill Moves Down (From GVL_Actuators.g_xMoveDrillDown)
	xDrillingBackward	: BOOL;		// Drill Moves Up (From GVL_Actuators.g_xMoveDrillUp)
	lrDrillingPosition	: LREAL;	// Drill Position (c_lrDrillingLowerLimit..c_lrDrillingUpperLimit)
	
	// Simulated Air Actuator
	xAirForward				: BOOL;		// Air Jet Active (From GVL_Actuators.g_xAirActuation)
	lrAirPosition			: LREAL;	// Air Actuator Position (c_lrAirLowerLimit..c_lrAirUpperLimit)
	lrProductOnAirPosition	: LREAL;	// Position of the Product Blown by the Air Jet
	
	// Simulated Rotating Table
	xTableForward	: BOOL;		// Table Turns (From GVL_Actuators.g_xMoveTable)
	lrTablePosition	: LREAL;	// Table Angle In Degrees (0..360)
	xTableGripper	: BOOL;		// Table Gripper Closed (From GVL_Actuators.g_xTableGripper)
	
	// Drill Motor and Product Count
	xDrillingActuator	: BOOL;	// Drill Motor Running (From GVL_Actuators.g_xDrillActuation)
	uiProductCounter	: UINT;	// Product Counter (Reserved, Not Used Yet)
	
	// Clear Command
	xClearProducts	: BOOL;	// Remove All Simulated Products (One Scan, Set on Start)
	
	// Actuator Force Commands (Fault Tests)
	xMovePistonForwardForceFALSE	: BOOL;	// Test Override: Hold GVL_Actuators.g_xMovePistonForward at FALSE
	xMovePistonForwardForceTRUE		: BOOL;	// Test Override: Hold GVL_Actuators.g_xMovePistonForward at TRUE
	xLeverGripperForceFALSE			: BOOL;	// Test Override: Hold GVL_Actuators.g_xLeverGripper at FALSE
	xLeverGripperForceTRUE			: BOOL;	// Test Override: Hold GVL_Actuators.g_xLeverGripper at TRUE
	xMoveLeverRightForceFALSE		: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveLeverRight at FALSE
	xMoveLeverRightForceTRUE		: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveLeverRight at TRUE
	xMoveElevatorUpForceFALSE		: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveElevatorUp at FALSE
	xMoveElevatorUpForceTRUE		: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveElevatorUp at TRUE
	xMoveElevatorDownForceFALSE		: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveElevatorDown at FALSE
	xMoveElevatorDownForceTRUE		: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveElevatorDown at TRUE
	xMoveDrillUpForceFALSE			: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveDrillUp at FALSE
	xMoveDrillUpForceTRUE			: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveDrillUp at TRUE
	xMoveDrillDownForceFALSE		: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveDrillDown at FALSE
	xMoveDrillDownForceTRUE			: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveDrillDown at TRUE
	xDrillActuationForceFALSE		: BOOL;	// Test Override: Hold GVL_Actuators.g_xDrillActuation at FALSE
	xDrillActuationForceTRUE		: BOOL;	// Test Override: Hold GVL_Actuators.g_xDrillActuation at TRUE
	xAirActuationForceFALSE			: BOOL;	// Test Override: Hold GVL_Actuators.g_xAirActuation at FALSE
	xAirActuationForceTRUE			: BOOL;	// Test Override: Hold GVL_Actuators.g_xAirActuation at TRUE
	xMoveTableForceFALSE			: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveTable at FALSE
	xMoveTableForceTRUE				: BOOL;	// Test Override: Hold GVL_Actuators.g_xMoveTable at TRUE
	xTableGripperForceFALSE			: BOOL;	// Test Override: Hold GVL_Actuators.g_xTableGripper at FALSE
	xTableGripperForceTRUE			: BOOL;	// Test Override: Hold GVL_Actuators.g_xTableGripper at TRUE
	
	// Sensor Force Commands (Fault Tests)
	xPistonStartPositionSensorForceTRUE		: BOOL;	// Test Override: Hold GVL_Sensors.g_xPistonStartPositionSensor at TRUE
	xPistonStartPositionSensorForceFALSE	: BOOL;	// Test Override: Hold GVL_Sensors.g_xPistonStartPositionSensor at FALSE
	xProductForLeverPickupForceTRUE			: BOOL;	// Test Override: Hold GVL_Sensors.g_xProductForLeverPickup at TRUE
	xProductForLeverPickupForceFALSE		: BOOL;	// Test Override: Hold GVL_Sensors.g_xProductForLeverPickup at FALSE
	xLeverLeftPositionSensorForceTRUE		: BOOL;	// Test Override: Hold GVL_Sensors.g_xLeverLeftPositionSensor at TRUE
	xLeverLeftPositionSensorForceFALSE		: BOOL;	// Test Override: Hold GVL_Sensors.g_xLeverLeftPositionSensor at FALSE
	xLeverRightPositionSensorForceTRUE		: BOOL;	// Test Override: Hold GVL_Sensors.g_xLeverRightPositionSensor at TRUE
	xLeverRightPositionSensorForceFALSE		: BOOL;	// Test Override: Hold GVL_Sensors.g_xLeverRightPositionSensor at FALSE
	xProductOnElevatorForceTRUE				: BOOL;	// Test Override: Hold GVL_Sensors.g_xProductOnElevator at TRUE
	xProductOnElevatorForceFALSE			: BOOL;	// Test Override: Hold GVL_Sensors.g_xProductOnElevator at FALSE
	xElevatorBottomSensorForceTRUE			: BOOL;	// Test Override: Hold GVL_Sensors.g_xElevatorBottomSensor at TRUE
	xElevatorBottomSensorForceFALSE			: BOOL;	// Test Override: Hold GVL_Sensors.g_xElevatorBottomSensor at FALSE
	xElevatorTopSensorForceTRUE				: BOOL;	// Test Override: Hold GVL_Sensors.g_xElevatorTopSensor at TRUE
	xElevatorTopSensorForceFALSE			: BOOL;	// Test Override: Hold GVL_Sensors.g_xElevatorTopSensor at FALSE
	xDrillBottomSensorForceTRUE				: BOOL;	// Test Override: Hold GVL_Sensors.g_xDrillBottomSensor at TRUE
	xDrillBottomSensorForceFALSE			: BOOL;	// Test Override: Hold GVL_Sensors.g_xDrillBottomSensor at FALSE
	xDrillTopSensorForceTRUE				: BOOL;	// Test Override: Hold GVL_Sensors.g_xDrillTopSensor at TRUE
	xDrillTopSensorForceFALSE				: BOOL;	// Test Override: Hold GVL_Sensors.g_xDrillTopSensor at FALSE
	xProductOnDrillingStationForceTRUE		: BOOL;	// Test Override: Hold GVL_Sensors.g_xProductOnDrillingStation at TRUE
	xProductOnDrillingStationForceFALSE		: BOOL;	// Test Override: Hold GVL_Sensors.g_xProductOnDrillingStation at FALSE
	xProductOnTableEntryForceTRUE			: BOOL;	// Test Override: Hold GVL_Sensors.g_xProductOnTableEntry at TRUE
	xProductOnTableEntryForceFALSE			: BOOL;	// Test Override: Hold GVL_Sensors.g_xProductOnTableEntry at FALSE
	xTablePickupPositionSensorForceTRUE		: BOOL;	// Test Override: Hold GVL_Sensors.g_xTablePickupPositionSensor at TRUE
	xTablePickupPositionSensorForceFALSE	: BOOL;	// Test Override: Hold GVL_Sensors.g_xTablePickupPositionSensor at FALSE
	xTableBlueDropPositionSensorForceTRUE	: BOOL;	// Test Override: Hold GVL_Sensors.g_xTableBlueDropPositionSensor at TRUE
	xTableBlueDropPositionSensorForceFALSE	: BOOL;	// Test Override: Hold GVL_Sensors.g_xTableBlueDropPositionSensor at FALSE
	xTableRedDropPositionSensorForceTRUE	: BOOL;	// Test Override: Hold GVL_Sensors.g_xTableRedDropPositionSensor at TRUE
	xTableRedDropPositionSensorForceFALSE	: BOOL;	// Test Override: Hold GVL_Sensors.g_xTableRedDropPositionSensor at FALSE
	
END_VAR

VAR CONSTANT
	
	// Piston Travel
	c_lrPistonLowerLimit	: LREAL := 0;	// Piston Home Position
	c_lrPistonUpperLimit	: LREAL := 170;	// Piston Fully Extended Position
	c_lrPistonIncrement		: LREAL := 1;	// Piston Travel Per Scan
	
	// Lever Travel
	c_lrLeverLowerLimit				: LREAL := 0;	// Lever Left End Position
	c_lrLeverUpperLimit				: LREAL := 180;	// Lever Right End Position
	c_lrLeverObstructionPosition	: LREAL := 140;	// Lever Position Above Which the Elevator Is Blocked
	c_lrLeverIncrement				: LREAL := 1;	// Lever Travel Per Scan
	
	// Elevator Travel
	c_lrElevatorLowerLimit	: LREAL := 0;	// Elevator Bottom Position
	c_lrElevatorUpperLimit	: LREAL := 280;	// Elevator Top Position
	c_lrElevatorIncrement	: LREAL := 2;	// Elevator Travel Per Scan
	
	// Drill Travel
	c_lrDrillingLowerLimit	: LREAL := 0;	// Drill Top Position
	c_lrDrillingUpperLimit	: LREAL := 80;	// Drill Bottom Position
	c_lrDrillingIncrement	: LREAL := 1;	// Drill Travel Per Scan
	
	// Air Actuator Travel
	c_lrAirLowerLimit	: LREAL := 0;	// Air Station Product Start Position
	c_lrAirUpperLimit	: LREAL := 280;	// Air Station Product End Position (Table Entry)
	c_lrAirIncrement	: LREAL := 5;	// Air Actuator Travel Per Scan
	
	// Rotating Table Travel
	c_lrTableIncrement	: LREAL := 1.2;	// Table Rotation Per Scan In Degrees
	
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
