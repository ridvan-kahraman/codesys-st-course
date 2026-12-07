(*******************************************************************************
* Name		: GVL_Main
* Project	: Codesys Course Project 04
* Brief		: Global Variables
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Floor Buttons and Position
	g_axFloorButtons			: ARRAY[EN_Floor.Ground..EN_Floor.Floor10] OF BOOL;	// Floor Buttons
	g_udiCurrentElevatorFloor	: UDINT;				// Current Elevator Floor
	g_xOnFloor					: BOOL;					// On Floor
	
	// Elevator Commands
	g_xCmdElevatorUp	: BOOL;					// Cmd Elevator Up
	g_xCmdElevatorDown	: BOOL;					// Cmd Elevator Down
	
END_VAR
