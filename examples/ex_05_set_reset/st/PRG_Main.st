(*==============================================================================
	Name		: PRG_Main
	Brief		: Set and Reset Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 05
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Set and Reset Example

PROGRAM PRG_Main

VAR
	
	// Motor With Set / Reset
	xMotor	: BOOL;	// Motor Output
	xStart	: BOOL;	// Start Button
	xStop	: BOOL;	// Stop Button
	
END_VAR


// --- Start Button Sets the Motor, Stop Button Resets It ---

xMotor S= xStart;
xMotor R= xStop;
