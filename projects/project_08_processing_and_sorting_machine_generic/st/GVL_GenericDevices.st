(*==============================================================================
	Name		: GVL_GenericDevices
	Brief		: Generic Devices Global Variables
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 08
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Generic Devices Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Extraction Station Devices
	g_fbPistonDevice	: FB_GenericDevice;	// Extraction Piston (Generic Device)
	
	// Lever Station Devices
	g_fbLeverDevice			: FB_GenericDevice;	// Lever Left / Right Movement (Generic Device)
	g_fbLeverGripperDevice	: FB_GenericDevice;	// Lever Gripper (Generic Device)
	
	// Elevator Station Devices
	g_fbElevatorDevice	: FB_GenericDevice;	// Elevator Up / Down Movement (Generic Device)
	
	// Drilling Station Devices
	g_fbDrillMovementDevice		: FB_GenericDevice;	// Drill Up / Down Movement (Generic Device)
	g_fbDrillActuationDevice	: FB_GenericDevice;	// Drill Motor (Generic Device)
	g_fbAirActuationDevice		: FB_GenericDevice;	// Air Jet to the Table (Generic Device)
	
	// Table Station Devices
	g_fbTableDevice			: FB_GenericDevice;	// Rotating Table Drive (Generic Device)
	g_fbTableGripperDevice	: FB_GenericDevice;	// Table Gripper (Generic Device)
	
END_VAR
