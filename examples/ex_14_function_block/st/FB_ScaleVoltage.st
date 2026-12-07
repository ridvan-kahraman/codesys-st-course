(*==============================================================================
	Name		: FB_ScaleVoltage
	Brief		: Scale Raw Analog Input and Check Limits
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 14
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Scale Raw Analog Input and Check Limits

FUNCTION_BLOCK FB_ScaleVoltage

VAR_INPUT
	
	i_iRawValue	: INT;	// Raw Analog Value (0..32767)
	
END_VAR

VAR_OUTPUT
	
	o_rVoltage	: REAL;	// Scaled Voltage (V)
	o_xUpLimit	: BOOL;	// Above 8 V
	o_xLowLimit	: BOOL;	// Below 2 V
	
END_VAR


// --- Scale the Raw Value to 0..10 V and Check the Limits ---

o_rVoltage := REAL#10.0 * INT_TO_REAL(i_iRawValue) / REAL#32767.0;

IF o_rVoltage > REAL#8.0 THEN
	
	o_xUpLimit	:= TRUE;
	o_xLowLimit	:= FALSE;
	
ELSIF o_rVoltage < REAL#2.0 THEN
	
	o_xUpLimit	:= FALSE;
	o_xLowLimit	:= TRUE;
	
ELSE
	
	o_xUpLimit	:= FALSE;
	o_xLowLimit	:= FALSE;
	
END_IF
