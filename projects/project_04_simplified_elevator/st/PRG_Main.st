(*==============================================================================
	Name		: PRG_Main
	Brief		: Main Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 04
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Main Program

PROGRAM PRG_Main

VAR
	
	// Floor Request
	udiRequestedFloor	: UDINT;	// Floor of the Last Pressed Button
	eFloor				: EN_Floor;	// Scanned Floor
	
END_VAR


// --- Buttons Scan ---

FOR eFloor := EN_Floor.Ground TO EN_Floor.Floor10 DO
	
	IF GVL_Main.g_axFloorButtons[eFloor] THEN
		
		udiRequestedFloor := TO_UDINT(eFloor);
		
	END_IF
	
END_FOR



// --- Elevator Controls ---

IF GVL_Main.g_udiCurrentElevatorFloor < udiRequestedFloor THEN
	
	GVL_Main.g_xCmdElevatorUp	:= TRUE;
	GVL_Main.g_xCmdElevatorDown	:= FALSE;
	
ELSIF GVL_Main.g_udiCurrentElevatorFloor > udiRequestedFloor THEN
	
	GVL_Main.g_xCmdElevatorUp	:= FALSE;
	GVL_Main.g_xCmdElevatorDown	:= TRUE;
	
ELSIF	GVL_Main.g_udiCurrentElevatorFloor = udiRequestedFloor	AND
		GVL_Main.g_xOnFloor										THEN
	
	GVL_Main.g_xCmdElevatorUp	:= FALSE;
	GVL_Main.g_xCmdElevatorDown	:= FALSE;
	
END_IF
