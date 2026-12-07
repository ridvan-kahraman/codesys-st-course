(*==============================================================================
	Name		: PRG_Main
	Brief		: Star-Delta Motor Starter (Ladder)
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 18
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Star-Delta Motor Starter (Ladder)

PROGRAM PRG_Main

VAR
	
	// Start Button and Motor
	xStart			: BOOL;				// Start Button
	xStop			: BOOL;				// Stop Button
	xMainContact	: BOOL;				// Main Contactor
	xStarContact	: BOOL;				// Star Contactor
	xDeltaContact	: BOOL;				// Delta Contactor
	tonTimer1		: TON;				// Star to Delta Timer
	tPresetTime		: TIME := T#10S;	// Star to Delta Time
	tElapsedTime	: TIME;				// Star Time Elapsed (From tonTimer1.ET)
	iMemory			: INT;				// Step Memory for the Ladder Rungs
	
END_VAR
