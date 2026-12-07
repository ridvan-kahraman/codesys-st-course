(*==============================================================================
	Name		: GVL_Line
	Brief		: Line State, Fault and Production Counters
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 10
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Line State, Fault and Production Counters

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Machine and Station State
	g_eMachineState		: EN_MachineState;	// Machine State (From PRG_Main)
	g_xLineRunning		: BOOL;				// Machine State Running (For the HMI)
	g_xLineStopping		: BOOL;				// Machine State Stopping (For the HMI)
	g_xLineFault		: BOOL;				// Machine State Fault (For the HMI)
	g_eFault			: EN_LineFault;		// First Fault That Stopped the Line
	g_eFillStep			: EN_FillStep;		// Filling Station Step (From FB_FillStation)
	g_eCapStep			: EN_CapStep;		// Capping Station Step (From FB_CapStation)
	g_udiBottlesFilled	: UDINT;			// Bottles Filled Since Power on
	g_udiBottlesCapped	: UDINT;			// Bottles Capped Since Power on
	g_rFillLevel		: REAL;				// Level In the Bottle at the Filler In % (From PRG_Simulation)
	g_uiCapsInMagazine	: UINT;				// Caps Left In the Magazine (From PRG_Simulation)
	
END_VAR
