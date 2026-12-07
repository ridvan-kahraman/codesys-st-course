(*==============================================================================
	Name		: PRG_Main
	Brief		: Action Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 12
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Action Example

PROGRAM PRG_Main

VAR
	
	// Lamp Selection
	iNum	: INT := 0;	// Selected Lamp Number
	xLamp1	: BOOL;		// Lamp 1 Output
	xLamp2	: BOOL;		// Lamp 2 Output
	xLamp3	: BOOL;		// Lamp 3 Output
	xStart	: BOOL;		// Start Button (Used In Ladder Action ACT)
	xMotor	: BOOL;		// Motor Output (Used In Ladder Action ACT)
	
END_VAR


// --- Turn on the Lamp Selected by iNum, All Others Off ---

CASE iNum OF
	
	0:
		
		xLamp1	:= FALSE;
		xLamp2	:= FALSE;
		xLamp3	:= FALSE;
		
	1:
		
		xLamp1	:= TRUE;
		xLamp2	:= FALSE;
		xLamp3	:= FALSE;
		
	2:
		
		xLamp1	:= FALSE;
		xLamp2	:= TRUE;
		xLamp3	:= FALSE;
		
	3:
		
		xLamp1	:= FALSE;
		xLamp2	:= FALSE;
		xLamp3	:= TRUE;
	
ELSE
	
	xLamp1	:= FALSE;
	xLamp2	:= FALSE;
	xLamp3	:= FALSE;
	
END_CASE



// --- Run the Ladder Action: Start Button Drives the Motor ---

ACT();
