(*******************************************************************************
* Name		: PRG_Simulation
* Project	: Codesys Course Project 07
* Brief		: Simulation Program
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Simulation Program

PROGRAM PRG_Simulation

VAR
	
	// Simulated Pistons
	alrPistonPosition				: ARRAY[EN_Piston.Piston1..EN_Piston.Piston7] OF LREAL;	// Piston Position
	
	// Command Force Values (Fault Tests)
	xPiston1CmdForceTRUE			: BOOL;						// Piston1 Cmd Force TRUE
	xPiston1CmdForceFALSE			: BOOL;						// Piston1 Cmd Force FALSE
	xPiston2CmdForceTRUE			: BOOL;						// Piston2 Cmd Force TRUE
	xPiston2CmdForceFALSE			: BOOL;						// Piston2 Cmd Force FALSE
	xPiston3CmdForceTRUE			: BOOL;						// Piston3 Cmd Force TRUE
	xPiston3CmdForceFALSE			: BOOL;						// Piston3 Cmd Force FALSE
	xPiston4CmdForceTRUE			: BOOL;						// Piston4 Cmd Force TRUE
	xPiston4CmdForceFALSE			: BOOL;						// Piston4 Cmd Force FALSE
	xPiston5CmdForwardForceTRUE		: BOOL;						// Piston5 Cmd Forward Force TRUE
	xPiston5CmdForwardForceFALSE	: BOOL;						// Piston5 Cmd Forward Force FALSE
	xPiston5CmdBackwardForceTRUE	: BOOL;						// Piston5 Cmd Backward Force TRUE
	xPiston5CmdBackwardForceFALSE	: BOOL;						// Piston5 Cmd Backward Force FALSE
	xPiston6CmdForwardForceTRUE		: BOOL;						// Piston6 Cmd Forward Force TRUE
	xPiston6CmdForwardForceFALSE	: BOOL;						// Piston6 Cmd Forward Force FALSE
	xPiston6CmdBackwardForceTRUE	: BOOL;						// Piston6 Cmd Backward Force TRUE
	xPiston6CmdBackwardForceFALSE	: BOOL;						// Piston6 Cmd Backward Force FALSE
	xPiston7CmdForwardForceTRUE		: BOOL;						// Piston7 Cmd Forward Force TRUE
	xPiston7CmdForwardForceFALSE	: BOOL;						// Piston7 Cmd Forward Force FALSE
	xPiston7CmdBackwardForceTRUE	: BOOL;						// Piston7 Cmd Backward Force TRUE
	xPiston7CmdBackwardForceFALSE	: BOOL;						// Piston7 Cmd Backward Force FALSE
	
	// Limit Sensor Force Values (Fault Tests)
	xPiston2PositiveLimitForceTRUE	: BOOL;						// Piston2 Positive Limit Force TRUE
	xPiston2PositiveLimitForceFALSE	: BOOL;						// Piston2 Positive Limit Force FALSE
	xPiston3NegativeLimitForceTRUE	: BOOL;						// Piston3 Negative Limit Force TRUE
	xPiston3NegativeLimitForceFALSE	: BOOL;						// Piston3 Negative Limit Force FALSE
	xPiston4PositiveLimitForceTRUE	: BOOL;						// Piston4 Positive Limit Force TRUE
	xPiston4PositiveLimitForceFALSE	: BOOL;						// Piston4 Positive Limit Force FALSE
	xPiston4NegativeLimitForceTRUE	: BOOL;						// Piston4 Negative Limit Force TRUE
	xPiston4NegativeLimitForceFALSE	: BOOL;						// Piston4 Negative Limit Force FALSE
	xPiston5PositiveLimitForceTRUE	: BOOL;						// Piston5 Positive Limit Force TRUE
	xPiston5PositiveLimitForceFALSE	: BOOL;						// Piston5 Positive Limit Force FALSE
	xPiston6NegativeLimitForceTRUE	: BOOL;						// Piston6 Negative Limit Force TRUE
	xPiston6NegativeLimitForceFALSE	: BOOL;						// Piston6 Negative Limit Force FALSE
	xPiston7PositiveLimitForceTRUE	: BOOL;						// Piston7 Positive Limit Force TRUE
	xPiston7PositiveLimitForceFALSE	: BOOL;						// Piston7 Positive Limit Force FALSE
	xPiston7NegativeLimitForceTRUE	: BOOL;						// Piston7 Negative Limit Force TRUE
	xPiston7NegativeLimitForceFALSE	: BOOL;						// Piston7 Negative Limit Force FALSE
	
	// Fault Texts for the HMI
	sPiston1FaultString	: STRING;					// Piston1 Fault String
	sPiston2FaultString	: STRING;					// Piston2 Fault String
	sPiston3FaultString	: STRING;					// Piston3 Fault String
	sPiston4FaultString	: STRING;					// Piston4 Fault String
	sPiston5FaultString	: STRING;					// Piston5 Fault String
	sPiston6FaultString	: STRING;					// Piston6 Fault String
	sPiston7FaultString	: STRING;					// Piston7 Fault String
	
	// State Texts for the HMI
	sPiston1StateString	: STRING;					// Piston1 State String
	sPiston2StateString	: STRING;					// Piston2 State String
	sPiston3StateString	: STRING;					// Piston3 State String
	sPiston4StateString	: STRING;					// Piston4 State String
	sPiston5StateString	: STRING;					// Piston5 State String
	sPiston6StateString	: STRING;					// Piston6 State String
	sPiston7StateString	: STRING;					// Piston7 State String
	
END_VAR

VAR CONSTANT
	
	// Piston Travel
	c_lrPistonLowerLimit	: LREAL := 0;	// Piston Lower Limit
	c_lrPistonUpperLimit	: LREAL := 180;	// Piston Upper Limit
	c_lrPistonIncrement		: LREAL := 2;	// Piston Increment
	
END_VAR


// --- Main Logic ---

IF xPiston1CmdForceTRUE THEN
	
	GVL_Main.g_xPiston1Cmd := TRUE;
	
ELSIF xPiston1CmdForceFALSE THEN
	
	GVL_Main.g_xPiston1Cmd := FALSE;
	
END_IF

IF xPiston2CmdForceTRUE THEN
	
	GVL_Main.g_xPiston2Cmd := TRUE;
	
ELSIF xPiston2CmdForceFALSE THEN
	
	GVL_Main.g_xPiston2Cmd := FALSE;
	
END_IF

IF xPiston3CmdForceTRUE THEN
	
	GVL_Main.g_xPiston3Cmd := TRUE;
	
ELSIF xPiston3CmdForceFALSE THEN
	
	GVL_Main.g_xPiston3Cmd := FALSE;
	
END_IF

IF xPiston4CmdForceTRUE THEN
	
	GVL_Main.g_xPiston4Cmd := TRUE;
	
ELSIF xPiston4CmdForceFALSE THEN
	
	GVL_Main.g_xPiston4Cmd := FALSE;
	
END_IF

IF xPiston5CmdForwardForceTRUE THEN
	
	GVL_Main.g_xPiston5CmdForward := TRUE;
	
ELSIF xPiston5CmdForwardForceFALSE THEN
	
	GVL_Main.g_xPiston5CmdForward := FALSE;
	
END_IF

IF xPiston5CmdBackwardForceTRUE THEN
	
	GVL_Main.g_xPiston5CmdBackward := TRUE;
	
ELSIF xPiston5CmdBackwardForceFALSE THEN
	
	GVL_Main.g_xPiston5CmdBackward := FALSE;
	
END_IF

IF xPiston6CmdForwardForceTRUE THEN
	
	GVL_Main.g_xPiston6CmdForward := TRUE;
	
ELSIF xPiston6CmdForwardForceFALSE THEN
	
	GVL_Main.g_xPiston6CmdForward := FALSE;
	
END_IF

IF xPiston6CmdBackwardForceTRUE THEN
	
	GVL_Main.g_xPiston6CmdBackward := TRUE;
	
ELSIF xPiston6CmdBackwardForceFALSE THEN
	
	GVL_Main.g_xPiston6CmdBackward := FALSE;
	
END_IF

IF xPiston7CmdForwardForceTRUE THEN
	
	GVL_Main.g_xPiston7CmdForward := TRUE;
	
ELSIF xPiston7CmdForwardForceFALSE THEN
	
	GVL_Main.g_xPiston7CmdForward := FALSE;
	
END_IF

IF xPiston7CmdBackwardForceTRUE THEN
	
	GVL_Main.g_xPiston7CmdBackward := TRUE;
	
ELSIF xPiston7CmdBackwardForceFALSE THEN
	
	GVL_Main.g_xPiston7CmdBackward := FALSE;
	
END_IF



// --- Piston 1 Actuation ---

IF	GVL_Main.g_xPiston1Cmd											AND
	alrPistonPosition[EN_Piston.Piston1] <= c_lrPistonUpperLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston1] := alrPistonPosition[EN_Piston.Piston1] + c_lrPistonIncrement;
	
ELSIF	NOT GVL_Main.g_xPiston1Cmd										AND
		alrPistonPosition[EN_Piston.Piston1] >= c_lrPistonLowerLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston1] := alrPistonPosition[EN_Piston.Piston1] - c_lrPistonIncrement;
	
END_IF



// --- Piston 2 Actuation ---

IF	GVL_Main.g_xPiston2Cmd											AND
	alrPistonPosition[EN_Piston.Piston2] <= c_lrPistonUpperLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston2] := alrPistonPosition[EN_Piston.Piston2] + c_lrPistonIncrement;
	
ELSIF	NOT GVL_Main.g_xPiston2Cmd										AND
		alrPistonPosition[EN_Piston.Piston2] >= c_lrPistonLowerLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston2] := alrPistonPosition[EN_Piston.Piston2] - c_lrPistonIncrement;
	
END_IF



// --- Piston 3 Actuation ---

IF	GVL_Main.g_xPiston3Cmd											AND
	alrPistonPosition[EN_Piston.Piston3] <= c_lrPistonUpperLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston3] := alrPistonPosition[EN_Piston.Piston3] + c_lrPistonIncrement;
	
ELSIF	NOT GVL_Main.g_xPiston3Cmd										AND
		alrPistonPosition[EN_Piston.Piston3] >= c_lrPistonLowerLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston3] := alrPistonPosition[EN_Piston.Piston3] - c_lrPistonIncrement;
	
END_IF



// --- Piston 4 Actuation ---

IF	GVL_Main.g_xPiston4Cmd											AND
	alrPistonPosition[EN_Piston.Piston4] <= c_lrPistonUpperLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston4] := alrPistonPosition[EN_Piston.Piston4] + c_lrPistonIncrement;
	
ELSIF	NOT GVL_Main.g_xPiston4Cmd										AND
		alrPistonPosition[EN_Piston.Piston4] >= c_lrPistonLowerLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston4] := alrPistonPosition[EN_Piston.Piston4] - c_lrPistonIncrement;
	
END_IF



// --- Piston 5 Actuation ---

IF	GVL_Main.g_xPiston5CmdForward									AND
	alrPistonPosition[EN_Piston.Piston5] <= c_lrPistonUpperLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston5] := alrPistonPosition[EN_Piston.Piston5] + c_lrPistonIncrement;
	
ELSIF	GVL_Main.g_xPiston5CmdBackward									AND
		alrPistonPosition[EN_Piston.Piston5] >= c_lrPistonLowerLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston5] := alrPistonPosition[EN_Piston.Piston5] - c_lrPistonIncrement;
	
END_IF



// --- Piston 6 Actuation ---

IF	GVL_Main.g_xPiston6CmdForward									AND
	alrPistonPosition[EN_Piston.Piston6] <= c_lrPistonUpperLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston6] := alrPistonPosition[EN_Piston.Piston6] + c_lrPistonIncrement;
	
ELSIF	GVL_Main.g_xPiston6CmdBackward									AND
		alrPistonPosition[EN_Piston.Piston6] >= c_lrPistonLowerLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston6] := alrPistonPosition[EN_Piston.Piston6] - c_lrPistonIncrement;
	
END_IF



// --- Piston 7 Actuation ---

IF	GVL_Main.g_xPiston7CmdForward									AND
	alrPistonPosition[EN_Piston.Piston7] <= c_lrPistonUpperLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston7] := alrPistonPosition[EN_Piston.Piston7] + c_lrPistonIncrement;
	
ELSIF	GVL_Main.g_xPiston7CmdBackward									AND
		alrPistonPosition[EN_Piston.Piston7] >= c_lrPistonLowerLimit	THEN
	
	alrPistonPosition[EN_Piston.Piston7] := alrPistonPosition[EN_Piston.Piston7] - c_lrPistonIncrement;
	
END_IF

GVL_Main.g_xPiston2PositiveLimit	:= alrPistonPosition[EN_Piston.Piston2] >= c_lrPistonUpperLimit;
GVL_Main.g_xPiston3NegativeLimit	:= alrPistonPosition[EN_Piston.Piston3] <= c_lrPistonLowerLimit;
GVL_Main.g_xPiston4PositiveLimit	:= alrPistonPosition[EN_Piston.Piston4] >= c_lrPistonUpperLimit;
GVL_Main.g_xPiston4NegativeLimit	:= alrPistonPosition[EN_Piston.Piston4] <= c_lrPistonLowerLimit;
GVL_Main.g_xPiston5PositiveLimit	:= alrPistonPosition[EN_Piston.Piston5] >= c_lrPistonUpperLimit;
GVL_Main.g_xPiston6NegativeLimit	:= alrPistonPosition[EN_Piston.Piston6] <= c_lrPistonLowerLimit;
GVL_Main.g_xPiston7PositiveLimit	:= alrPistonPosition[EN_Piston.Piston7] >= c_lrPistonUpperLimit;
GVL_Main.g_xPiston7NegativeLimit	:= alrPistonPosition[EN_Piston.Piston7] <= c_lrPistonLowerLimit;

IF xPiston2PositiveLimitForceTRUE THEN
	
	GVL_Main.g_xPiston2PositiveLimit := TRUE;
	
ELSIF xPiston2PositiveLimitForceFALSE THEN
	
	GVL_Main.g_xPiston2PositiveLimit := FALSE;
	
END_IF

IF xPiston3NegativeLimitForceTRUE THEN
	
	GVL_Main.g_xPiston3NegativeLimit := TRUE;
	
ELSIF xPiston3NegativeLimitForceFALSE THEN
	
	GVL_Main.g_xPiston3NegativeLimit := FALSE;
	
END_IF

IF xPiston4PositiveLimitForceTRUE THEN
	
	GVL_Main.g_xPiston4PositiveLimit := TRUE;
	
ELSIF xPiston4PositiveLimitForceFALSE THEN
	
	GVL_Main.g_xPiston4PositiveLimit := FALSE;
	
END_IF

IF xPiston4NegativeLimitForceTRUE THEN
	
	GVL_Main.g_xPiston4NegativeLimit := TRUE;
	
ELSIF xPiston4NegativeLimitForceFALSE THEN
	
	GVL_Main.g_xPiston4NegativeLimit := FALSE;
	
END_IF

IF xPiston5PositiveLimitForceTRUE THEN
	
	GVL_Main.g_xPiston5PositiveLimit := TRUE;
	
ELSIF xPiston5PositiveLimitForceFALSE THEN
	
	GVL_Main.g_xPiston5PositiveLimit := FALSE;
	
END_IF

IF xPiston6NegativeLimitForceTRUE THEN
	
	GVL_Main.g_xPiston6NegativeLimit := TRUE;
	
ELSIF xPiston6NegativeLimitForceFALSE THEN
	
	GVL_Main.g_xPiston6NegativeLimit := FALSE;
	
END_IF

IF xPiston7PositiveLimitForceTRUE THEN
	
	GVL_Main.g_xPiston7PositiveLimit := TRUE;
	
ELSIF xPiston7PositiveLimitForceFALSE THEN
	
	GVL_Main.g_xPiston7PositiveLimit := FALSE;
	
END_IF

IF xPiston7NegativeLimitForceTRUE THEN
	
	GVL_Main.g_xPiston7NegativeLimit := TRUE;
	
ELSIF xPiston7NegativeLimitForceFALSE THEN
	
	GVL_Main.g_xPiston7NegativeLimit := FALSE;
	
END_IF

IF GVL_Main.g_iPiston1DeviceFault = INT#0 THEN
	
	sPiston1FaultString := '';
	
ELSIF GVL_Main.g_iPiston1DeviceFault = INT#10 THEN
	
	sPiston1FaultString := '';
	
ELSIF GVL_Main.g_iPiston1DeviceFault = INT#20 THEN
	
	sPiston1FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston1DeviceFault = INT#30 THEN
	
	sPiston1FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston1DeviceFault = INT#40 THEN
	
	sPiston1FaultString	:= '';
	
END_IF

IF GVL_Main.g_iPiston2DeviceFault = INT#0 THEN
	
	sPiston2FaultString := '';
	
ELSIF GVL_Main.g_iPiston2DeviceFault = INT#10 THEN
	
	sPiston2FaultString := '';
	
ELSIF GVL_Main.g_iPiston2DeviceFault = INT#20 THEN
	
	sPiston2FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston2DeviceFault = INT#30 THEN
	
	sPiston2FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston2DeviceFault = INT#40 THEN
	
	sPiston2FaultString	:= '';
	
END_IF

IF GVL_Main.g_iPiston3DeviceFault = INT#0 THEN
	
	sPiston3FaultString := '';
	
ELSIF GVL_Main.g_iPiston3DeviceFault = INT#10 THEN
	
	sPiston3FaultString := '';
	
ELSIF GVL_Main.g_iPiston3DeviceFault = INT#20 THEN
	
	sPiston3FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston3DeviceFault = INT#30 THEN
	
	sPiston3FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston3DeviceFault = INT#40 THEN
	
	sPiston3FaultString	:= '';
	
END_IF

IF GVL_Main.g_iPiston4DeviceFault = INT#0 THEN
	
	sPiston4FaultString := '';
	
ELSIF GVL_Main.g_iPiston4DeviceFault = INT#10 THEN
	
	sPiston4FaultString := '';
	
ELSIF GVL_Main.g_iPiston4DeviceFault = INT#20 THEN
	
	sPiston4FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston4DeviceFault = INT#30 THEN
	
	sPiston4FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston4DeviceFault = INT#40 THEN
	
	sPiston4FaultString	:= '';
	
END_IF

IF GVL_Main.g_iPiston5DeviceFault = INT#0 THEN
	
	sPiston5FaultString := '';
	
ELSIF GVL_Main.g_iPiston5DeviceFault = INT#10 THEN
	
	sPiston5FaultString := '';
	
ELSIF GVL_Main.g_iPiston5DeviceFault = INT#20 THEN
	
	sPiston5FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston5DeviceFault = INT#30 THEN
	
	sPiston5FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston5DeviceFault = INT#40 THEN
	
	sPiston5FaultString	:= '';
	
END_IF

IF GVL_Main.g_iPiston6DeviceFault = INT#0 THEN
	
	sPiston6FaultString := '';
	
ELSIF GVL_Main.g_iPiston6DeviceFault = INT#10 THEN
	
	sPiston6FaultString := '';
	
ELSIF GVL_Main.g_iPiston6DeviceFault = INT#20 THEN
	
	sPiston6FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston6DeviceFault = INT#30 THEN
	
	sPiston6FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston6DeviceFault = INT#40 THEN
	
	sPiston6FaultString	:= '';
	
END_IF

IF GVL_Main.g_iPiston7DeviceFault = INT#0 THEN
	
	sPiston7FaultString := '';
	
ELSIF GVL_Main.g_iPiston7DeviceFault = INT#10 THEN
	
	sPiston7FaultString := '';
	
ELSIF GVL_Main.g_iPiston7DeviceFault = INT#20 THEN
	
	sPiston7FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston7DeviceFault = INT#30 THEN
	
	sPiston7FaultString	:= '';
	
ELSIF GVL_Main.g_iPiston7DeviceFault = INT#40 THEN
	
	sPiston7FaultString	:= '';
	
END_IF

IF GVL_Main.g_iPiston1DeviceState = INT#0 THEN
	
	sPiston1StateString := '';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#10 THEN
	
	sPiston1StateString := '';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#20 THEN
	
	sPiston1StateString	:= '';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#30 THEN
	
	sPiston1StateString	:= '';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#40 THEN
	
	sPiston1StateString	:= '';
	
END_IF

IF GVL_Main.g_iPiston1DeviceState = INT#0 THEN
	
	sPiston1StateString := '';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#10 THEN
	
	sPiston1StateString := '';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#20 THEN
	
	sPiston1StateString	:= '';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#30 THEN
	
	sPiston1StateString	:= '';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#40 THEN
	
	sPiston1StateString	:= '';
	
END_IF

IF GVL_Main.g_iPiston2DeviceState = INT#0 THEN
	
	sPiston2StateString := '';
	
ELSIF GVL_Main.g_iPiston2DeviceState = INT#10 THEN
	
	sPiston2StateString := '';
	
ELSIF GVL_Main.g_iPiston2DeviceState = INT#20 THEN
	
	sPiston2StateString	:= '';
	
ELSIF GVL_Main.g_iPiston2DeviceState = INT#30 THEN
	
	sPiston2StateString	:= '';
	
ELSIF GVL_Main.g_iPiston2DeviceState = INT#40 THEN
	
	sPiston2StateString	:= '';
	
END_IF

IF GVL_Main.g_iPiston3DeviceState = INT#0 THEN
	
	sPiston3StateString := '';
	
ELSIF GVL_Main.g_iPiston3DeviceState = INT#10 THEN
	
	sPiston3StateString := '';
	
ELSIF GVL_Main.g_iPiston3DeviceState = INT#20 THEN
	
	sPiston3StateString	:= '';
	
ELSIF GVL_Main.g_iPiston3DeviceState = INT#30 THEN
	
	sPiston3StateString	:= '';
	
ELSIF GVL_Main.g_iPiston3DeviceState = INT#40 THEN
	
	sPiston3StateString	:= '';
	
END_IF

IF GVL_Main.g_iPiston4DeviceState = INT#0 THEN
	
	sPiston4StateString := '';
	
ELSIF GVL_Main.g_iPiston4DeviceState = INT#10 THEN
	
	sPiston4StateString := '';
	
ELSIF GVL_Main.g_iPiston4DeviceState = INT#20 THEN
	
	sPiston4StateString	:= '';
	
ELSIF GVL_Main.g_iPiston4DeviceState = INT#30 THEN
	
	sPiston4StateString	:= '';
	
ELSIF GVL_Main.g_iPiston4DeviceState = INT#40 THEN
	
	sPiston4StateString	:= '';
	
END_IF

IF GVL_Main.g_iPiston5DeviceState = INT#0 THEN
	
	sPiston5StateString := '';
	
ELSIF GVL_Main.g_iPiston5DeviceState = INT#10 THEN
	
	sPiston5StateString := '';
	
ELSIF GVL_Main.g_iPiston5DeviceState = INT#20 THEN
	
	sPiston5StateString	:= '';
	
ELSIF GVL_Main.g_iPiston5DeviceState = INT#30 THEN
	
	sPiston5StateString	:= '';
	
ELSIF GVL_Main.g_iPiston5DeviceState = INT#40 THEN
	
	sPiston5StateString	:= '';
	
END_IF

IF GVL_Main.g_iPiston6DeviceState = INT#0 THEN
	
	sPiston6StateString := '';
	
ELSIF GVL_Main.g_iPiston6DeviceState = INT#10 THEN
	
	sPiston6StateString := '';
	
ELSIF GVL_Main.g_iPiston6DeviceState = INT#20 THEN
	
	sPiston6StateString	:= '';
	
ELSIF GVL_Main.g_iPiston6DeviceState = INT#30 THEN
	
	sPiston6StateString	:= '';
	
ELSIF GVL_Main.g_iPiston6DeviceState = INT#40 THEN
	
	sPiston6StateString	:= '';
	
END_IF

IF GVL_Main.g_iPiston7DeviceState = INT#0 THEN
	
	sPiston7StateString := '';
	
ELSIF GVL_Main.g_iPiston7DeviceState = INT#10 THEN
	
	sPiston7StateString := '';
	
ELSIF GVL_Main.g_iPiston7DeviceState = INT#20 THEN
	
	sPiston7StateString	:= '';
	
ELSIF GVL_Main.g_iPiston7DeviceState = INT#30 THEN
	
	sPiston7StateString	:= '';
	
ELSIF GVL_Main.g_iPiston7DeviceState = INT#40 THEN
	
	sPiston7StateString	:= '';
	
END_IF
