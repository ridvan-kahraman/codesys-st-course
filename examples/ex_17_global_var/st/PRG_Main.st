(*==============================================================================
	Name		: PRG_Main
	Brief		: Global Variables Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 17
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Global Variables Example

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



// --- Copy the Counter to the Global Variable ---

GVL_Counter.g_iNum1 := iNum;



// --- Call the CFC Program ---

PRG_AddOffset();
