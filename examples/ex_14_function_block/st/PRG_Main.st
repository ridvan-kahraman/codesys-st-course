(*==============================================================================
	Name		: PRG_Main
	Brief		: Function Block Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 14
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Function Block Example

PROGRAM PRG_Main

VAR
	
	// Analog Input Scaling
	iInput			: INT;				// Raw Analog Input
	rVoltage		: REAL;				// Scaled Voltage (V)
	xUpLimit		: BOOL;				// Upper Limit Reached
	xLowLimit		: BOOL;				// Lower Limit Reached
	fbVoltageRead	: FB_ScaleVoltage;	// Voltage Scaling Block
	
END_VAR


// --- Read the Analog Input Through the Function Block ---

fbVoltageRead(
	i_iRawValue	:= iInput,
	o_rVoltage	=> rVoltage,
	o_xUpLimit	=> xUpLimit,
	o_xLowLimit	=> xLowLimit);
