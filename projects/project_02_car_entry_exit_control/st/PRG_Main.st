(*==============================================================================
	Name		: PRG_Main
	Brief		: Main Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 02
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Main Program

PROGRAM PRG_Main

VAR
	
	// Sensors and Lights
	xSensor1	: BOOL;	// Outer Sensor S01 (TRUE = Car Detected)
	xSensor2	: BOOL;	// Inner Sensor S02 (TRUE = Car Detected)
	xRedLight	: BOOL;	// Red Light: A Car Is Passing
	xGreenLight	: BOOL;	// Green Light: Passage Free
	xR01		: BOOL;	// Car Entering (Latched by S01, Cleared by S02)
	xR02		: BOOL;	// Car Leaving (Latched by S02, Cleared by S01)
	
	// Reset and Car Position
	xReset	: BOOL;	// Reset Button (Clears xR01 and xR02)
	xCarPos	: BOOL;	// Car Position for the Visualization
	
	// Sensor Edge Detection
	rtS01RTrig	: R_Trig;	// Rising Edge of Sensor S01
	rtS02RTrig	: R_Trig;	// Rising Edge of Sensor S02
	ftS01FTrig	: F_Trig;	// Falling Edge of Sensor S01
	ftS02FTrig	: F_Trig;	// Falling Edge of Sensor S02
	
END_VAR


// --- Main Logic ---

rtS01RTrig(
	CLK	:= xSensor1);

rtS02RTrig(
	CLK	:= xSensor2);

ftS01FTrig(
	CLK	:= xSensor1);

ftS02FTrig(
	CLK	:= xSensor2);

xR01 R= xReset;
xR02 R= xReset;

xRedLight	:= xR01 OR xR02;
xGreenLight	:= NOT xRedLight;

xR01 S= rtS01RTrig.Q AND xGreenLight;
xR02 S= rtS02RTrig.Q AND xGreenLight;

xR01 R= ftS02FTrig.Q AND NOT xR02;
xR02 R= ftS01FTrig.Q AND NOT xR01;
