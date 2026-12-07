(*******************************************************************************
* Name		: PRG_Main
* Project	: Codesys Course Project 07
* Brief		: Main Program
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Main Program

PROGRAM PRG_Main

VAR
	
	// Generic Device Instances
	fbPiston1	: FB_GenericDevice;	// Piston1
	fbPiston2	: FB_GenericDevice;	// Piston2
	fbPiston3	: FB_GenericDevice;	// Piston3
	fbPiston4	: FB_GenericDevice;	// Piston4
	fbPiston5	: FB_GenericDevice;	// Piston5
	fbPiston6	: FB_GenericDevice;	// Piston6
	fbPiston7	: FB_GenericDevice;	// Piston7
	
END_VAR


// --- Main Logic ---

GenericDevices_Call();
