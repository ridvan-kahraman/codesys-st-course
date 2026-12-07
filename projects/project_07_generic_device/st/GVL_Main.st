(*******************************************************************************
* Name		: GVL_Main
* Project	: Codesys Course Project 07
* Brief		: Main Global Variables
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Main Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Piston 1 - Single Actuation - No Feedback
	g_xPiston1Cmd				: BOOL;			// Piston1 Cmd
	
	// Piston 2 - Single Actuation - Single Enable Feedback
	g_xPiston2Cmd			: BOOL;			// Piston2 Cmd
	g_xPiston2PositiveLimit	: BOOL;			// Piston2 Positive Limit
	
	// Piston 3 - Single Actuation - Single Disable Feedback
	g_xPiston3Cmd			: BOOL;			// Piston3 Cmd
	g_xPiston3NegativeLimit	: BOOL;			// Piston3 Negative Limit
	
	// Piston 4 - Single Actuation - Double Feedback
	g_xPiston4Cmd			: BOOL;			// Piston4 Cmd
	g_xPiston4NegativeLimit	: BOOL;			// Piston4 Negative Limit
	g_xPiston4PositiveLimit	: BOOL;			// Piston4 Positive Limit
	
	// Piston 5 - Double Actuation - Single Enable Feedback
	g_xPiston5CmdForward	: BOOL;			// Piston5 Cmd Forward
	g_xPiston5CmdBackward	: BOOL;			// Piston5 Cmd Backward
	g_xPiston5PositiveLimit	: BOOL;			// Piston5 Positive Limit
	
	// Piston 6 - Double Actuation - Single Disable Feedback
	g_xPiston6CmdForward	: BOOL;			// Piston6 Cmd Forward
	g_xPiston6CmdBackward	: BOOL;			// Piston6 Cmd Backward
	g_xPiston6NegativeLimit	: BOOL;			// Piston6 Negative Limit
	
	// Piston 7 - Double Actuation - Double Feedback
	g_xPiston7CmdForward	: BOOL;			// Piston7 Cmd Forward
	g_xPiston7CmdBackward	: BOOL;			// Piston7 Cmd Backward
	g_xPiston7NegativeLimit	: BOOL;			// Piston7 Negative Limit
	g_xPiston7PositiveLimit	: BOOL;			// Piston7 Positive Limit
	
	// Generic Device Variables
	g_xEnablePiston1	: BOOL := TRUE;	// Enable Piston1
	g_xEnablePiston2	: BOOL := TRUE;	// Enable Piston2
	g_xEnablePiston3	: BOOL := TRUE;	// Enable Piston3
	g_xEnablePiston4	: BOOL := TRUE;	// Enable Piston4
	g_xEnablePiston5	: BOOL := TRUE;	// Enable Piston5
	g_xEnablePiston6	: BOOL := TRUE;	// Enable Piston6
	g_xEnablePiston7	: BOOL := TRUE;	// Enable Piston7
	
	// Piston Commands
	g_xPiston1DeviceCmd	: BOOL;			// Piston1 Device Cmd
	g_xPiston2DeviceCmd	: BOOL;			// Piston2 Device Cmd
	g_xPiston3DeviceCmd	: BOOL;			// Piston3 Device Cmd
	g_xPiston4DeviceCmd	: BOOL;			// Piston4 Device Cmd
	g_xPiston5DeviceCmd	: BOOL;			// Piston5 Device Cmd
	g_xPiston6DeviceCmd	: BOOL;			// Piston6 Device Cmd
	g_xPiston7DeviceCmd	: BOOL;			// Piston7 Device Cmd
	
	// Piston States
	g_iPiston1DeviceState	: INT;			// Piston1 Device State
	g_iPiston2DeviceState	: INT;			// Piston2 Device State
	g_iPiston3DeviceState	: INT;			// Piston3 Device State
	g_iPiston4DeviceState	: INT;			// Piston4 Device State
	g_iPiston5DeviceState	: INT;			// Piston5 Device State
	g_iPiston6DeviceState	: INT;			// Piston6 Device State
	g_iPiston7DeviceState	: INT;			// Piston7 Device State
	
	// Piston Faults
	g_iPiston1DeviceFault	: INT;			// Piston1 Device Fault
	g_iPiston2DeviceFault	: INT;			// Piston2 Device Fault
	g_iPiston3DeviceFault	: INT;			// Piston3 Device Fault
	g_iPiston4DeviceFault	: INT;			// Piston4 Device Fault
	g_iPiston5DeviceFault	: INT;			// Piston5 Device Fault
	g_iPiston6DeviceFault	: INT;			// Piston6 Device Fault
	g_iPiston7DeviceFault	: INT;			// Piston7 Device Fault
	
END_VAR
