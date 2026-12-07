(*==============================================================================
	Name		: PRG_Main
	Brief		: Two Motor Sequence Control (Ladder)
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 19
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Two Motor Sequence Control (Ladder)

PROGRAM PRG_Main

VAR
	
	// Start Button and Motor
	xStart			: BOOL;				// Start Button
	xStop			: BOOL;				// Stop Button
	xSystem			: BOOL;				// System on (Self-Holding)
	tonTimer1		: TON;				// Motor 2 Start Delay
	tPresetTime1	: TIME := T#10S;	// Delay Before Motor 2
	tElapsedTime1	: TIME;				// Elapsed Delay
	xMotor1			: BOOL;				// Motor 1 Output
	xMotor2			: BOOL;				// Motor 2 Output
	tonTimer2		: TON;				// System Run Timer
	tPresetTime2	: TIME := T#15S;	// System Run Time
	tElapsedTime2	: TIME;				// Elapsed Run Time
	
END_VAR
