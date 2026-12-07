(*==============================================================================
	Name		: GVL_Main
	Brief		: Main Global Variables
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 07
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Main Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Piston 1 - Single Actuation - No Feedback
	g_xPiston1Cmd	: BOOL;	// Piston 1 Valve (From fbPiston1.o_xEnableDeviceActuator)
	
	// Piston 2 - Single Actuation - Single Enable Feedback
	g_xPiston2Cmd			: BOOL;	// Piston 2 Valve (From fbPiston2.o_xEnableDeviceActuator)
	g_xPiston2PositiveLimit	: BOOL;	// Piston 2 Extended Sensor (From PRG_Simulation)
	
	// Piston 3 - Single Actuation - Single Disable Feedback
	g_xPiston3Cmd			: BOOL;	// Piston 3 Valve (From fbPiston3.o_xEnableDeviceActuator)
	g_xPiston3NegativeLimit	: BOOL;	// Piston 3 Retracted Sensor (From PRG_Simulation)
	
	// Piston 4 - Single Actuation - Double Feedback
	g_xPiston4Cmd			: BOOL;	// Piston 4 Valve (From fbPiston4.o_xEnableDeviceActuator)
	g_xPiston4NegativeLimit	: BOOL;	// Piston 4 Retracted Sensor (From PRG_Simulation)
	g_xPiston4PositiveLimit	: BOOL;	// Piston 4 Extended Sensor (From PRG_Simulation)
	
	// Piston 5 - Double Actuation - Single Enable Feedback
	g_xPiston5CmdForward	: BOOL;	// Piston 5 Extend Valve (From fbPiston5.o_xEnableDeviceActuator)
	g_xPiston5CmdBackward	: BOOL;	// Piston 5 Retract Valve (From fbPiston5.o_xDisableDeviceActuator)
	g_xPiston5PositiveLimit	: BOOL;	// Piston 5 Extended Sensor (From PRG_Simulation)
	
	// Piston 6 - Double Actuation - Single Disable Feedback
	g_xPiston6CmdForward	: BOOL;	// Piston 6 Extend Valve (From fbPiston6.o_xEnableDeviceActuator)
	g_xPiston6CmdBackward	: BOOL;	// Piston 6 Retract Valve (From fbPiston6.o_xDisableDeviceActuator)
	g_xPiston6NegativeLimit	: BOOL;	// Piston 6 Retracted Sensor (From PRG_Simulation)
	
	// Piston 7 - Double Actuation - Double Feedback
	g_xPiston7CmdForward	: BOOL;	// Piston 7 Extend Valve (From fbPiston7.o_xEnableDeviceActuator)
	g_xPiston7CmdBackward	: BOOL;	// Piston 7 Retract Valve (From fbPiston7.o_xDisableDeviceActuator)
	g_xPiston7NegativeLimit	: BOOL;	// Piston 7 Retracted Sensor (From PRG_Simulation)
	g_xPiston7PositiveLimit	: BOOL;	// Piston 7 Extended Sensor (From PRG_Simulation)
	
	// Generic Device Variables
	g_xEnablePiston1	: BOOL := TRUE;	// Enable fbPiston1 (FALSE = Device Off)
	g_xEnablePiston2	: BOOL := TRUE;	// Enable fbPiston2 (FALSE = Device Off)
	g_xEnablePiston3	: BOOL := TRUE;	// Enable fbPiston3 (FALSE = Device Off)
	g_xEnablePiston4	: BOOL := TRUE;	// Enable fbPiston4 (FALSE = Device Off)
	g_xEnablePiston5	: BOOL := TRUE;	// Enable fbPiston5 (FALSE = Device Off)
	g_xEnablePiston6	: BOOL := TRUE;	// Enable fbPiston6 (FALSE = Device Off)
	g_xEnablePiston7	: BOOL := TRUE;	// Enable fbPiston7 (FALSE = Device Off)
	
	// Piston Commands
	g_xPiston1DeviceCmd	: BOOL;	// Piston 1 Request (TRUE = Extend, Set by the Operator)
	g_xPiston2DeviceCmd	: BOOL;	// Piston 2 Request (TRUE = Extend, Set by the Operator)
	g_xPiston3DeviceCmd	: BOOL;	// Piston 3 Request (TRUE = Extend, Set by the Operator)
	g_xPiston4DeviceCmd	: BOOL;	// Piston 4 Request (TRUE = Extend, Set by the Operator)
	g_xPiston5DeviceCmd	: BOOL;	// Piston 5 Request (TRUE = Extend, Set by the Operator)
	g_xPiston6DeviceCmd	: BOOL;	// Piston 6 Request (TRUE = Extend, Set by the Operator)
	g_xPiston7DeviceCmd	: BOOL;	// Piston 7 Request (TRUE = Extend, Set by the Operator)
	
	// Piston States
	g_iPiston1DeviceState	: INT;	// Piston 1 State (From fbPiston1.o_eDeviceState)
	g_iPiston2DeviceState	: INT;	// Piston 2 State (From fbPiston2.o_eDeviceState)
	g_iPiston3DeviceState	: INT;	// Piston 3 State (From fbPiston3.o_eDeviceState)
	g_iPiston4DeviceState	: INT;	// Piston 4 State (From fbPiston4.o_eDeviceState)
	g_iPiston5DeviceState	: INT;	// Piston 5 State (From fbPiston5.o_eDeviceState)
	g_iPiston6DeviceState	: INT;	// Piston 6 State (From fbPiston6.o_eDeviceState)
	g_iPiston7DeviceState	: INT;	// Piston 7 State (From fbPiston7.o_eDeviceState)
	
	// Piston Faults
	g_iPiston1DeviceFault	: INT;	// Piston 1 Fault (From fbPiston1.o_eDeviceFault)
	g_iPiston2DeviceFault	: INT;	// Piston 2 Fault (From fbPiston2.o_eDeviceFault)
	g_iPiston3DeviceFault	: INT;	// Piston 3 Fault (From fbPiston3.o_eDeviceFault)
	g_iPiston4DeviceFault	: INT;	// Piston 4 Fault (From fbPiston4.o_eDeviceFault)
	g_iPiston5DeviceFault	: INT;	// Piston 5 Fault (From fbPiston5.o_eDeviceFault)
	g_iPiston6DeviceFault	: INT;	// Piston 6 Fault (From fbPiston6.o_eDeviceFault)
	g_iPiston7DeviceFault	: INT;	// Piston 7 Fault (From fbPiston7.o_eDeviceFault)
	
END_VAR
