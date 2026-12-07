(*==============================================================================
	Name		: GVL_Main
	Brief		: Global Variables
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 04
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Floor Buttons
	g_axFloorButtons	: ARRAY[EN_Floor.Ground..EN_Floor.Floor10] OF BOOL;	// Floor Call Buttons (TRUE = Pressed)
	
	// Elevator Position
	g_udiCurrentElevatorFloor	: UDINT;	// Floor the Elevator Last Stopped at
	g_xOnFloor					: BOOL;		// Elevator Stands Level With A Floor
	
	// Elevator Commands
	g_xCmdElevatorUp	: BOOL;	// Move Elevator Up (From PRG_Main)
	g_xCmdElevatorDown	: BOOL;	// Move Elevator Down (From PRG_Main)
	
END_VAR
