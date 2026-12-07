(*==============================================================================
	Name		: PRG_Main
	Brief		: Exclusive OR (XOR) Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 02
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Exclusive OR (XOR) Example

PROGRAM PRG_Main

VAR
	
	// Buttons and Motor
	xButton1	: BOOL;	// Button 1 (First XOR Input)
	xButton2	: BOOL;	// Button 2 (Second XOR Input)
	xMotor		: BOOL;	// Motor Output
	
END_VAR


// --- Motor Runs When Exactly One Button Is Pressed ---

IF	(xButton1 AND NOT xButton2)	OR
	(NOT xButton1 AND xButton2)	THEN
	
	xMotor := TRUE;
	
ELSE
	
	xMotor := FALSE;
	
END_IF

(*
	Same Logic In One Line: xMotor := xButton1 XOR xButton2;
*)
