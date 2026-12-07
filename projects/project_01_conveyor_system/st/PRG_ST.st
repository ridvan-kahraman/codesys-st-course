(*==============================================================================
	Name		: PRG_ST
	Brief		: ST Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 01
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// ST Program

PROGRAM PRG_ST


// --- Main Logic ---

IF GVL_Main.g_xStart THEN
	
	GVL_Main.g_xConveyor1	:= TRUE;
	GVL_Main.g_xConveyor2	:= TRUE;
	GVL_Main.g_xConveyor3	:= TRUE;
	
END_IF

IF GVL_Main.g_xStop THEN
	
	GVL_Main.g_xConveyor1	:= FALSE;
	GVL_Main.g_xConveyor2	:= FALSE;
	GVL_Main.g_xConveyor3	:= FALSE;
	
END_IF

GVL_Main.g_ctuC1(
	CU		:= GVL_Main.g_xSensor1,
	RESET	:= GVL_Main.g_xStop OR GVL_Main.g_xPiston,
	PV		:= WORD#3);

GVL_Main.g_wVal1 := GVL_Main.g_ctuC1.CV;

GVL_Main.g_ctuC2(
	CU		:= GVL_Main.g_xSensor2,
	RESET	:= GVL_Main.g_xStop OR GVL_Main.g_xPiston,
	PV		:= WORD#5);

GVL_Main.g_wVal2 := GVL_Main.g_ctuC2.CV;

GVL_Main.g_ctuC3(
	CU		:= GVL_Main.g_xSensor3,
	RESET	:= GVL_Main.g_xStop OR GVL_Main.g_xPiston,
	PV		:= WORD#8);

GVL_Main.g_wVal3 := GVL_Main.g_ctuC3.CV;

GVL_Main.g_tonT1(
	IN	:= GVL_Main.g_xPiston,
	PT	:= T#5S);

GVL_Main.g_tElapsedTime := GVL_Main.g_tonT1.ET;

IF GVL_Main.g_wVal1 = WORD#3 THEN
	
	GVL_Main.g_xConveyor1 := FALSE;
	
END_IF

IF GVL_Main.g_wVal2 = WORD#5 THEN
	
	GVL_Main.g_xConveyor2 := FALSE;
	
END_IF

IF GVL_Main.g_wVal3 = WORD#8 THEN
	
	GVL_Main.g_xConveyor3 := FALSE;
	
END_IF

IF	GVL_Main.g_ctuC1.Q	AND
	GVL_Main.g_ctuC2.Q	AND
	GVL_Main.g_ctuC3.Q	THEN
	
	GVL_Main.g_xPiston := TRUE;
	
ELSIF GVL_Main.g_tonT1.Q THEN
	
	GVL_Main.g_xPiston := FALSE;
	
END_IF
