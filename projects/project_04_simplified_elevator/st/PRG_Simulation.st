(*******************************************************************************
* Name		: PRG_Simulation
* Project	: Codesys Course Project 04
* Brief		: Simulation Program
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Simulation Program

PROGRAM PRG_Simulation

VAR
	
	// Simulated Elevator
	udiCurrentElevatorPosition	: UDINT := 0;	// Current Elevator Position
	uiElevatorVelocity			: UINT := 2;	// Elevator Velocity
	
END_VAR

VAR CONSTANT
	
	// Elevator Travel Limits
	c_uiLowerPositionLimit	: UINT := 0;	// Lower Position Limit
	c_uiUpperPositionLimit	: UINT := 1000;	// Upper Position Limit
	
END_VAR


// --- Main Logic ---

IF	GVL_Main.g_xCmdElevatorUp							AND
	udiCurrentElevatorPosition < c_uiUpperPositionLimit	THEN
	
	udiCurrentElevatorPosition := udiCurrentElevatorPosition + uiElevatorVelocity;
	
END_IF

IF	GVL_Main.g_xCmdElevatorDown							AND
	udiCurrentElevatorPosition > c_uiLowerPositionLimit	THEN
	
	udiCurrentElevatorPosition := udiCurrentElevatorPosition - uiElevatorVelocity;
	
END_IF

GVL_Main.g_xOnFloor := udiCurrentElevatorPosition MOD UDINT#100 = UDINT#0;

IF GVL_Main.g_xOnFloor THEN
	
	GVL_Main.g_udiCurrentElevatorFloor := udiCurrentElevatorPosition / UDINT#100;
	
END_IF
