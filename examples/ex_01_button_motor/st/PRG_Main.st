(*==============================================================================
	Name		: PRG_Main
	Brief		: Button and Motor Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 01
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Button and Motor Example

PROGRAM PRG_Main

VAR
	
	// Start Button and Motor
	xStart	: BOOL;	// Start Button
	xMotor	: BOOL;	// Motor Output
	
END_VAR


// --- Motor Runs While Start Button Is Pressed ---

IF xStart THEN
	
	xMotor := TRUE;
	
ELSE
	
	xMotor := FALSE;
	
END_IF

(*
	Same Logic In One Line: xMotor := xStart;
*)
