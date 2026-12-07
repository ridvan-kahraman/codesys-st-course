(*==============================================================================
	Name		: GVL_Buttons
	Brief		: Buttons Global Variables
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 08
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Buttons Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Operator Buttons
	g_xStartButton		: BOOL;	// Start Button (TRUE = Pressed)
	g_xStopButton		: BOOL;	// Stop Button (TRUE = Pressed)
	g_xEmergencyButton	: BOOL;	// Emergency Stop Button (TRUE = Pressed, Machine Stops)
	g_xResetButton		: BOOL;	// Fault Reset Button (TRUE = Pressed)
	g_xHoldButton		: BOOL;	// Hold Button (TRUE = Pressed)
	
END_VAR
