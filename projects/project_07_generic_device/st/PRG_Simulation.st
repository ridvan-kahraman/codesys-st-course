(*==============================================================================
	Name		: PRG_Simulation
	Brief		: Simulation Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 07
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Simulation Program

PROGRAM PRG_Simulation

VAR
	
	// Simulated Pistons
	alrPistonPosition	: ARRAY[EN_Piston.Piston1..EN_Piston.Piston7] OF LREAL;	// Simulated Piston Positions (c_lrPistonLowerLimit..c_lrPistonUpperLimit)
	
	// Command Force Values (Fault Tests)
	xPiston1CmdForceTRUE			: BOOL;	// Test Override: Hold GVL_Main.g_xPiston1Cmd at TRUE
	xPiston1CmdForceFALSE			: BOOL;	// Test Override: Hold GVL_Main.g_xPiston1Cmd at FALSE
	xPiston2CmdForceTRUE			: BOOL;	// Test Override: Hold GVL_Main.g_xPiston2Cmd at TRUE
	xPiston2CmdForceFALSE			: BOOL;	// Test Override: Hold GVL_Main.g_xPiston2Cmd at FALSE
	xPiston3CmdForceTRUE			: BOOL;	// Test Override: Hold GVL_Main.g_xPiston3Cmd at TRUE
	xPiston3CmdForceFALSE			: BOOL;	// Test Override: Hold GVL_Main.g_xPiston3Cmd at FALSE
	xPiston4CmdForceTRUE			: BOOL;	// Test Override: Hold GVL_Main.g_xPiston4Cmd at TRUE
	xPiston4CmdForceFALSE			: BOOL;	// Test Override: Hold GVL_Main.g_xPiston4Cmd at FALSE
	xPiston5CmdForwardForceTRUE		: BOOL;	// Test Override: Hold GVL_Main.g_xPiston5CmdForward at TRUE
	xPiston5CmdForwardForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston5CmdForward at FALSE
	xPiston5CmdBackwardForceTRUE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston5CmdBackward at TRUE
	xPiston5CmdBackwardForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston5CmdBackward at FALSE
	xPiston6CmdForwardForceTRUE		: BOOL;	// Test Override: Hold GVL_Main.g_xPiston6CmdForward at TRUE
	xPiston6CmdForwardForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston6CmdForward at FALSE
	xPiston6CmdBackwardForceTRUE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston6CmdBackward at TRUE
	xPiston6CmdBackwardForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston6CmdBackward at FALSE
	xPiston7CmdForwardForceTRUE		: BOOL;	// Test Override: Hold GVL_Main.g_xPiston7CmdForward at TRUE
	xPiston7CmdForwardForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston7CmdForward at FALSE
	xPiston7CmdBackwardForceTRUE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston7CmdBackward at TRUE
	xPiston7CmdBackwardForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston7CmdBackward at FALSE
	
	// Limit Sensor Force Values (Fault Tests)
	xPiston2PositiveLimitForceTRUE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston2PositiveLimit at TRUE
	xPiston2PositiveLimitForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston2PositiveLimit at FALSE
	xPiston3NegativeLimitForceTRUE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston3NegativeLimit at TRUE
	xPiston3NegativeLimitForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston3NegativeLimit at FALSE
	xPiston4PositiveLimitForceTRUE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston4PositiveLimit at TRUE
	xPiston4PositiveLimitForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston4PositiveLimit at FALSE
	xPiston4NegativeLimitForceTRUE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston4NegativeLimit at TRUE
	xPiston4NegativeLimitForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston4NegativeLimit at FALSE
	xPiston5PositiveLimitForceTRUE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston5PositiveLimit at TRUE
	xPiston5PositiveLimitForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston5PositiveLimit at FALSE
	xPiston6NegativeLimitForceTRUE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston6NegativeLimit at TRUE
	xPiston6NegativeLimitForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston6NegativeLimit at FALSE
	xPiston7PositiveLimitForceTRUE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston7PositiveLimit at TRUE
	xPiston7PositiveLimitForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston7PositiveLimit at FALSE
	xPiston7NegativeLimitForceTRUE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston7NegativeLimit at TRUE
	xPiston7NegativeLimitForceFALSE	: BOOL;	// Test Override: Hold GVL_Main.g_xPiston7NegativeLimit at FALSE
	
	// Fault Texts for the HMI
	sPiston1FaultString	: STRING;	// Piston 1 Fault Text for the Visualization
	sPiston2FaultString	: STRING;	// Piston 2 Fault Text for the Visualization
	sPiston3FaultString	: STRING;	// Piston 3 Fault Text for the Visualization
	sPiston4FaultString	: STRING;	// Piston 4 Fault Text for the Visualization
	sPiston5FaultString	: STRING;	// Piston 5 Fault Text for the Visualization
	sPiston6FaultString	: STRING;	// Piston 6 Fault Text for the Visualization
	sPiston7FaultString	: STRING;	// Piston 7 Fault Text for the Visualization
	
	// State Texts for the HMI
	sPiston1StateString	: STRING;	// Piston 1 State Text for the Visualization
	sPiston2StateString	: STRING;	// Piston 2 State Text for the Visualization
	sPiston3StateString	: STRING;	// Piston 3 State Text for the Visualization
	sPiston4StateString	: STRING;	// Piston 4 State Text for the Visualization
	sPiston5StateString	: STRING;	// Piston 5 State Text for the Visualization
	sPiston6StateString	: STRING;	// Piston 6 State Text for the Visualization
	sPiston7StateString	: STRING;	// Piston 7 State Text for the Visualization
	
END_VAR

VAR CONSTANT
	
	// Piston Travel
	c_lrPistonLowerLimit	: LREAL := 0;	// Piston Home Position
	c_lrPistonUpperLimit	: LREAL := 180;	// Piston Fully Extended Position
	c_lrPistonIncrement		: LREAL := 2;	// Piston Travel Per Scan
	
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
	
	sPiston1FaultString := 'No Fault';
	
ELSIF GVL_Main.g_iPiston1DeviceFault = INT#10 THEN
	
	sPiston1FaultString := 'Enable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston1DeviceFault = INT#20 THEN
	
	sPiston1FaultString	:= 'Disable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston1DeviceFault = INT#30 THEN
	
	sPiston1FaultString	:= 'Actuator Fault';
	
ELSIF GVL_Main.g_iPiston1DeviceFault = INT#40 THEN
	
	sPiston1FaultString	:= 'Generic Fault';
	
END_IF

IF GVL_Main.g_iPiston2DeviceFault = INT#0 THEN
	
	sPiston2FaultString := 'No Fault';
	
ELSIF GVL_Main.g_iPiston2DeviceFault = INT#10 THEN
	
	sPiston2FaultString := 'Enable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston2DeviceFault = INT#20 THEN
	
	sPiston2FaultString	:= 'Disable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston2DeviceFault = INT#30 THEN
	
	sPiston2FaultString	:= 'Actuator Fault';
	
ELSIF GVL_Main.g_iPiston2DeviceFault = INT#40 THEN
	
	sPiston2FaultString	:= 'Generic Fault';
	
END_IF

IF GVL_Main.g_iPiston3DeviceFault = INT#0 THEN
	
	sPiston3FaultString := 'No Fault';
	
ELSIF GVL_Main.g_iPiston3DeviceFault = INT#10 THEN
	
	sPiston3FaultString := 'Enable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston3DeviceFault = INT#20 THEN
	
	sPiston3FaultString	:= 'Disable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston3DeviceFault = INT#30 THEN
	
	sPiston3FaultString	:= 'Actuator Fault';
	
ELSIF GVL_Main.g_iPiston3DeviceFault = INT#40 THEN
	
	sPiston3FaultString	:= 'Generic Fault';
	
END_IF

IF GVL_Main.g_iPiston4DeviceFault = INT#0 THEN
	
	sPiston4FaultString := 'No Fault';
	
ELSIF GVL_Main.g_iPiston4DeviceFault = INT#10 THEN
	
	sPiston4FaultString := 'Enable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston4DeviceFault = INT#20 THEN
	
	sPiston4FaultString	:= 'Disable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston4DeviceFault = INT#30 THEN
	
	sPiston4FaultString	:= 'Actuator Fault';
	
ELSIF GVL_Main.g_iPiston4DeviceFault = INT#40 THEN
	
	sPiston4FaultString	:= 'Generic Fault';
	
END_IF

IF GVL_Main.g_iPiston5DeviceFault = INT#0 THEN
	
	sPiston5FaultString := 'No Fault';
	
ELSIF GVL_Main.g_iPiston5DeviceFault = INT#10 THEN
	
	sPiston5FaultString := 'Enable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston5DeviceFault = INT#20 THEN
	
	sPiston5FaultString	:= 'Disable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston5DeviceFault = INT#30 THEN
	
	sPiston5FaultString	:= 'Actuator Fault';
	
ELSIF GVL_Main.g_iPiston5DeviceFault = INT#40 THEN
	
	sPiston5FaultString	:= 'Generic Fault';
	
END_IF

IF GVL_Main.g_iPiston6DeviceFault = INT#0 THEN
	
	sPiston6FaultString := 'No Fault';
	
ELSIF GVL_Main.g_iPiston6DeviceFault = INT#10 THEN
	
	sPiston6FaultString := 'Enable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston6DeviceFault = INT#20 THEN
	
	sPiston6FaultString	:= 'Disable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston6DeviceFault = INT#30 THEN
	
	sPiston6FaultString	:= 'Actuator Fault';
	
ELSIF GVL_Main.g_iPiston6DeviceFault = INT#40 THEN
	
	sPiston6FaultString	:= 'Generic Fault';
	
END_IF

IF GVL_Main.g_iPiston7DeviceFault = INT#0 THEN
	
	sPiston7FaultString := 'No Fault';
	
ELSIF GVL_Main.g_iPiston7DeviceFault = INT#10 THEN
	
	sPiston7FaultString := 'Enable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston7DeviceFault = INT#20 THEN
	
	sPiston7FaultString	:= 'Disable Feedback Fault';
	
ELSIF GVL_Main.g_iPiston7DeviceFault = INT#30 THEN
	
	sPiston7FaultString	:= 'Actuator Fault';
	
ELSIF GVL_Main.g_iPiston7DeviceFault = INT#40 THEN
	
	sPiston7FaultString	:= 'Generic Fault';
	
END_IF

IF GVL_Main.g_iPiston1DeviceState = INT#0 THEN
	
	sPiston1StateString := 'Off';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#10 THEN
	
	sPiston1StateString := 'Disabled';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#20 THEN
	
	sPiston1StateString	:= 'Enabling';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#30 THEN
	
	sPiston1StateString	:= 'Enabled';
	
ELSIF GVL_Main.g_iPiston1DeviceState = INT#40 THEN
	
	sPiston1StateString	:= 'Disabling';
	
END_IF

IF GVL_Main.g_iPiston2DeviceState = INT#0 THEN
	
	sPiston2StateString := 'Off';
	
ELSIF GVL_Main.g_iPiston2DeviceState = INT#10 THEN
	
	sPiston2StateString := 'Disabled';
	
ELSIF GVL_Main.g_iPiston2DeviceState = INT#20 THEN
	
	sPiston2StateString	:= 'Enabling';
	
ELSIF GVL_Main.g_iPiston2DeviceState = INT#30 THEN
	
	sPiston2StateString	:= 'Enabled';
	
ELSIF GVL_Main.g_iPiston2DeviceState = INT#40 THEN
	
	sPiston2StateString	:= 'Disabling';
	
END_IF

IF GVL_Main.g_iPiston3DeviceState = INT#0 THEN
	
	sPiston3StateString := 'Off';
	
ELSIF GVL_Main.g_iPiston3DeviceState = INT#10 THEN
	
	sPiston3StateString := 'Disabled';
	
ELSIF GVL_Main.g_iPiston3DeviceState = INT#20 THEN
	
	sPiston3StateString	:= 'Enabling';
	
ELSIF GVL_Main.g_iPiston3DeviceState = INT#30 THEN
	
	sPiston3StateString	:= 'Enabled';
	
ELSIF GVL_Main.g_iPiston3DeviceState = INT#40 THEN
	
	sPiston3StateString	:= 'Disabling';
	
END_IF

IF GVL_Main.g_iPiston4DeviceState = INT#0 THEN
	
	sPiston4StateString := 'Off';
	
ELSIF GVL_Main.g_iPiston4DeviceState = INT#10 THEN
	
	sPiston4StateString := 'Disabled';
	
ELSIF GVL_Main.g_iPiston4DeviceState = INT#20 THEN
	
	sPiston4StateString	:= 'Enabling';
	
ELSIF GVL_Main.g_iPiston4DeviceState = INT#30 THEN
	
	sPiston4StateString	:= 'Enabled';
	
ELSIF GVL_Main.g_iPiston4DeviceState = INT#40 THEN
	
	sPiston4StateString	:= 'Disabling';
	
END_IF

IF GVL_Main.g_iPiston5DeviceState = INT#0 THEN
	
	sPiston5StateString := 'Off';
	
ELSIF GVL_Main.g_iPiston5DeviceState = INT#10 THEN
	
	sPiston5StateString := 'Disabled';
	
ELSIF GVL_Main.g_iPiston5DeviceState = INT#20 THEN
	
	sPiston5StateString	:= 'Enabling';
	
ELSIF GVL_Main.g_iPiston5DeviceState = INT#30 THEN
	
	sPiston5StateString	:= 'Enabled';
	
ELSIF GVL_Main.g_iPiston5DeviceState = INT#40 THEN
	
	sPiston5StateString	:= 'Disabling';
	
END_IF

IF GVL_Main.g_iPiston6DeviceState = INT#0 THEN
	
	sPiston6StateString := 'Off';
	
ELSIF GVL_Main.g_iPiston6DeviceState = INT#10 THEN
	
	sPiston6StateString := 'Disabled';
	
ELSIF GVL_Main.g_iPiston6DeviceState = INT#20 THEN
	
	sPiston6StateString	:= 'Enabling';
	
ELSIF GVL_Main.g_iPiston6DeviceState = INT#30 THEN
	
	sPiston6StateString	:= 'Enabled';
	
ELSIF GVL_Main.g_iPiston6DeviceState = INT#40 THEN
	
	sPiston6StateString	:= 'Disabling';
	
END_IF

IF GVL_Main.g_iPiston7DeviceState = INT#0 THEN
	
	sPiston7StateString := 'Off';
	
ELSIF GVL_Main.g_iPiston7DeviceState = INT#10 THEN
	
	sPiston7StateString := 'Disabled';
	
ELSIF GVL_Main.g_iPiston7DeviceState = INT#20 THEN
	
	sPiston7StateString	:= 'Enabling';
	
ELSIF GVL_Main.g_iPiston7DeviceState = INT#30 THEN
	
	sPiston7StateString	:= 'Enabled';
	
ELSIF GVL_Main.g_iPiston7DeviceState = INT#40 THEN
	
	sPiston7StateString	:= 'Disabling';
	
END_IF
