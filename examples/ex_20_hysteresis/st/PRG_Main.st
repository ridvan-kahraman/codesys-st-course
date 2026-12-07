(*==============================================================================
	Name		: PRG_Main
	Brief		: Hysteresis Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 20
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Hysteresis Example

PROGRAM PRG_Main

VAR
	
	// Temperature Control
	iCurrentTemp	: INT;			// Current Temperature
	iLowTemp		: INT := 23;	// Lower Limit
	iHighTemp		: INT := 27;	// Upper Limit
	xHeaterOnOff	: BOOL;			// Heater (Simple Two-Point Control)
	xHeaterHyst		: BOOL;			// Heater (With Hysteresis)
	fbHysteresis	: HYSTERESIS;	// Hysteresis Block
	
END_VAR


// --- Simple Two-Point Control: Heater Active Up to the Midpoint ---

IF iCurrentTemp <= (iLowTemp + iHighTemp) / INT#2 THEN
	
	xHeaterOnOff := TRUE;
	
ELSE
	
	xHeaterOnOff := FALSE;
	
END_IF



// --- Same Task With Hysteresis Between 23 and 27 ---

fbHysteresis(
	IN		:= iCurrentTemp,
	HIGH	:= 27,
	LOW		:= 23,
	OUT		=> xHeaterHyst);
