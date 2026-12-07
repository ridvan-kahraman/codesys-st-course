(*==============================================================================
	Name		: PRG_Main
	Brief		: IF ELSIF Counter Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 16
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// IF ELSIF Counter Example

PROGRAM PRG_Main

VAR
	
	// Counter Buttons
	xCountUp	: BOOL;	// Count Up Button
	xCountDown	: BOOL;	// Count Down Button
	iNum		: INT;	// Counter Value
	
END_VAR


// --- Count Up Or Down (Not Below Zero) on Each Button Press ---

IF xCountUp THEN
	
	iNum		:= iNum + INT#1;
	xCountUp	:= FALSE;
	
ELSIF xCountDown AND iNum > INT#0 THEN
	
	iNum		:= iNum - INT#1;
	xCountDown	:= FALSE;
	
END_IF
