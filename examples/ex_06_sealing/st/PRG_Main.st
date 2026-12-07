(*==============================================================================
	Name		: PRG_Main
	Brief		: Self-Holding (Sealing) Circuit Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 06
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Self-Holding (Sealing) Circuit Example

PROGRAM PRG_Main

VAR
	
	// Self-Holding Motor Circuit
	xCircuitBreaker	: BOOL;	// Circuit Breaker (NC)
	xStop			: BOOL;	// Stop Button (NC)
	xStart			: BOOL;	// Start Button
	xMotor			: BOOL;	// Motor Output
	
END_VAR


// --- Start Latches the Motor, Stop Or Circuit Breaker Releases It ---

xMotor :=
	(xCircuitBreaker AND xStop)	AND
	(xStart OR xMotor);
