(*==============================================================================
	Name		: GVL_Actuators
	Brief		: Actuators Global Variables
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Actuators Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Product Infeed
	g_xProductsInfeedEnable	: BOOL;	// Command to Enable the Product Production
	
	// Piston
	g_xMovePistonForward		: BOOL;	// Command to Move the Piston Forward
	
	// Lever
	g_xLeverGripper		: BOOL;	// Command to Grab Products on the Lever
	g_xMoveLeverRight	: BOOL;	// Command to Move the Lever Toward the Right
	
	// Elevator
	g_xMoveElevatorUp	: BOOL;	// Command to Move the Elevator Up
	g_xMoveElevatorDown	: BOOL;	// Command to Move the Elevator Down
	
	// Drill Travel
	g_xMoveDrillUp		: BOOL;	// Command to Move the Drill Up
	g_xMoveDrillDown	: BOOL;	// Command to Move the Drill Down
	
	// Drill and Air Actuator
	g_xDrillActuation	: BOOL;	// Command to Run the Drill
	g_xAirActuation		: BOOL;	// Command to Run the Air Actuator
	
	// Rotating Table
	g_xMoveTable	: BOOL;	// Command to Move the Rotating Table
	g_xTableGripper	: BOOL;	// Command to Grab Products on the Table
	
END_VAR
