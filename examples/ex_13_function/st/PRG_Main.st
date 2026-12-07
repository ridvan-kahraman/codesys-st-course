(*******************************************************************************
* Name		: PRG_Main
* Project	: Codesys Course Example 13
* Brief		: Function Example
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Function Example

PROGRAM PRG_Main

VAR
	
	// Analog Input Scaling
	rVoltage	: REAL;	// Scaled Voltage (V)
	iInput		: INT;	// Raw Analog Input
	
END_VAR


// --- Convert the Raw Analog Input to Volts ---

rVoltage := FN_ScaleVoltage(
	i_iRawValue	:= iInput);
