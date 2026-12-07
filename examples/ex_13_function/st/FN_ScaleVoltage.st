(*==============================================================================
	Name		: FN_ScaleVoltage
	Brief		: Scale Raw Analog Input to Volts
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 13
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Scale Raw Analog Input to Volts

FUNCTION FN_ScaleVoltage : REAL

VAR_INPUT
	
	i_iRawValue	: INT;	// Raw Analog Value (0..32767)
	
END_VAR


// --- Scale the Raw Value to 0..10 V ---

FN_ScaleVoltage := REAL#10.0 * INT_TO_REAL(i_iRawValue) / REAL#32767.0;
