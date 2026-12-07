(*******************************************************************************
* Name		: PRG_Main
* Project	: Codesys Course Example 07
* Brief		: FOR Loop Example
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// FOR Loop Example

PROGRAM PRG_Main

VAR
	
	// Average Calculation
	arValues	: ARRAY[EN_ValueIdx.Value1..EN_ValueIdx.Value5] OF REAL := [10, 20, 30, 40, 50];	// Values to Average
	
	// Loop Index and Result
	eValue		: EN_ValueIdx;	// Loop Value Index
	rAverage	: REAL := 0;	// Average Value
	
END_VAR


// --- Average of the Array Values ---

rAverage := 0;

FOR eValue := EN_ValueIdx.Value1 TO EN_ValueIdx.Value5 DO
	
	rAverage := rAverage + arValues[eValue];
	
END_FOR

rAverage := rAverage / REAL#5.0;
