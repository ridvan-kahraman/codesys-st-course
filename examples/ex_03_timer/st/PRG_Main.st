(*==============================================================================
	Name		: PRG_Main
	Brief		: On-Delay Timer (TON) Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 03
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// On-Delay Timer (TON) Example

PROGRAM PRG_Main

VAR
	
	// Delayed Motor Start
	tonMotorDelay	: TON;	// On-Delay Timer
	xStart			: BOOL;	// Start Button
	xMotor			: BOOL;	// Motor Output
	tElapsedTime	: TIME;	// Time Since Start (From tonMotorDelay.ET)
	
END_VAR


// --- Motor Starts 10 s After the Start Button Is Pressed ---

tonMotorDelay(
	IN	:= xStart,
	PT	:= T#10S);

tElapsedTime	:= tonMotorDelay.ET;
xMotor			:= tonMotorDelay.Q;

IF xStart THEN
	
	tonMotorDelay.IN := TRUE;
	
ELSE
	
	tonMotorDelay.IN := FALSE;
	
END_IF
