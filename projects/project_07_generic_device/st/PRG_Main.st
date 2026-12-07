(*==============================================================================
	Name		: PRG_Main
	Brief		: Main Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 07
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Main Program

PROGRAM PRG_Main

VAR
	
	// Generic Device Instances
	fbPiston1	: FB_GenericDevice;	// Piston 1: Single Actuation, No Feedback
	fbPiston2	: FB_GenericDevice;	// Piston 2: Single Actuation, Enabled Sensor
	fbPiston3	: FB_GenericDevice;	// Piston 3: Single Actuation, Disabled Sensor
	fbPiston4	: FB_GenericDevice;	// Piston 4: Single Actuation, Both Sensors
	fbPiston5	: FB_GenericDevice;	// Piston 5: Double Actuation, Enabled Sensor
	fbPiston6	: FB_GenericDevice;	// Piston 6: Double Actuation, Disabled Sensor
	fbPiston7	: FB_GenericDevice;	// Piston 7: Double Actuation, Both Sensors
	
END_VAR


// --- Main Logic ---

GenericDevices_Call();
