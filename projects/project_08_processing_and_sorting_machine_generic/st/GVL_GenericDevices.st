(*******************************************************************************
* Name		: GVL_GenericDevices
* Project	: Codesys Course Project 08
* Brief		: Generic Devices Global Variables
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Generic Devices Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Extraction Station Devices
	g_fbPistonDevice			: FB_GenericDevice;	// Piston Device
	
	// Lever Station Devices
	g_fbLeverDevice			: FB_GenericDevice;	// Lever Device
	g_fbLeverGripperDevice	: FB_GenericDevice;	// Lever Gripper Device
	
	// Elevator Station Devices
	g_fbElevatorDevice			: FB_GenericDevice;	// Elevator Device
	
	// Drilling Station Devices
	g_fbDrillMovementDevice		: FB_GenericDevice;	// Drill Movement Device
	g_fbDrillActuationDevice	: FB_GenericDevice;	// Drill Actuation Device
	g_fbAirActuationDevice		: FB_GenericDevice;	// Air Actuation Device
	
	// Table Station Devices
	g_fbTableDevice			: FB_GenericDevice;	// Table Device
	g_fbTableGripperDevice	: FB_GenericDevice;	// Table Gripper Device
	
END_VAR
