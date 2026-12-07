(*==============================================================================
	Name		: PRG_Main
	Brief		: WHILE DO Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 11
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// WHILE DO Example

PROGRAM PRG_Main

VAR
	
	// Value Change Buttons
	xDecrease		: BOOL;		// Decrease Enable
	xDecreaseButton	: BOOL;		// Subtract 10 From iValue (Cleared After Use)
	xIncrease		: BOOL;		// Increase Enable
	xIncreaseButton	: BOOL;		// Add 10 to iValue (Cleared After Use)
	iValue			: INT := 0;	// Value (0..100)
	
END_VAR


// --- Increase Or Decrease the Value In Steps of 10 Within 0..100 ---

WHILE	xIncrease			AND
		xIncreaseButton		AND
		iValue < INT#100	DO
	
	iValue			:= iValue + INT#10;
	xIncreaseButton	:= FALSE;
	EXIT;
	
END_WHILE

WHILE	xDecrease		AND
		xDecreaseButton	AND
		iValue > INT#0	DO
	
	iValue			:= iValue - INT#10;
	xDecreaseButton	:= FALSE;
	EXIT;
	
END_WHILE
