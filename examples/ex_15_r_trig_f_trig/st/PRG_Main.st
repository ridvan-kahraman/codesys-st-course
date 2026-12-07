(*==============================================================================
	Name		: PRG_Main
	Brief		: Edge Detection (R_TRIG, F_TRIG) Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 15
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Edge Detection (R_TRIG, F_TRIG) Example

PROGRAM PRG_Main

VAR
	
	// Edge Detection
	ftSensor1	: F_TRIG;	// Sensor 1 Falling Edge Detector
	rtSensor2	: R_TRIG;	// Sensor 2 Rising Edge Detector
	xSensor1	: BOOL;		// Sensor 1 (Watched for A Falling Edge)
	xSensor1Q	: BOOL;		// Sensor 1 Falling Edge
	xSensor2	: BOOL;		// Sensor 2 (Watched for A Rising Edge)
	xSensor2Q	: BOOL;		// Sensor 2 Rising Edge
	xLamp1		: BOOL;		// Lamp 1 Output
	xLamp2		: BOOL;		// Lamp 2 Output
	xReset		: BOOL;		// Reset Button
	
END_VAR


// --- Falling Edge of Sensor 1 ---

ftSensor1(
	CLK	:= xSensor1);

xSensor1Q := ftSensor1.Q;



// --- Rising Edge of Sensor 2 ---

rtSensor2(
	CLK	:= xSensor2);

xSensor2Q := rtSensor2.Q;



// --- Each Edge Latches Its Lamp ---

IF xSensor1Q THEN
	
	xLamp1 := TRUE;
	
END_IF

IF xSensor2Q THEN
	
	xLamp2 := TRUE;
	
END_IF



// --- Reset Turns Both Lamps Off ---

IF xReset THEN
	
	xLamp1	:= FALSE;
	xLamp2	:= FALSE;
	
END_IF
