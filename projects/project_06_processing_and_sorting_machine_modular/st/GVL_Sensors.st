(*==============================================================================
	Name		: GVL_Sensors
	Brief		: Sensors Global Variables
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 06
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Sensors Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Piston Sensors
	g_xProductOnPistonStartSensor	: BOOL;	// TRUE: Product Present at the Start Position of the Piston
	g_xPistonStartPositionSensor	: BOOL;	// TRUE: Piston Is at Its Negative Limit
	
	// Lever Sensors
	g_xProductForLeverPickup	: BOOL;	// TRUE: Product Present at the Lever Left Position
	g_xLeverLeftPositionSensor	: BOOL;	// TRUE: The Lever Is at the Left Position
	g_xLeverRightPositionSensor	: BOOL;	// TRUE: The Lever Is at the Right Position
	
	// Elevator Sensors
	g_xProductOnElevator	: BOOL;	// TRUE: Product Present on the Elevator
	g_xElevatorBottomSensor	: BOOL;	// TRUE: The Elevator Is at Its Bottom Position
	g_xElevatorTopSensor	: BOOL;	// TRUE: The Elevator Is at Its Top Position
	
	// Drilling Station Sensors
	g_xProductOnDrillingStation	: BOOL;	// TRUE: Product Present Below the Drill
	g_xDrillBottomSensor		: BOOL;	// TRUE: The Drill Is at Its Bottom Position
	g_xDrillTopSensor			: BOOL;	// TRUE: The Drill Is at Its Top Position
	
	// Table Entry and Color Sensors
	g_xProductOnTableEntry	: BOOL;	// TRUE: Product Present at the Table Entry
	g_xColorSensor			: BOOL;	// Color Detected at the Table Pickup Position - TRUE: Blue, FALSE: Red
	
	// Rotating Table Position Sensors
	g_xTablePickupPositionSensor	: BOOL;	// TRUE: The Rotating Table Gripper Is at the Pickup Position
	g_xTableBlueDropPositionSensor	: BOOL;	// TRUE: The Rotating Table Gripper Is at the Blue Drop Position
	g_xTableRedDropPositionSensor	: BOOL;	// TRUE: The Rotating Table Gripper Is at the Red Drop Position
	
END_VAR
