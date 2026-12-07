(*==============================================================================
	Name		: GVL_SignalManagement
	Brief		: Signal Management Global Variables
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Signal Management Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Signal List and Manager
	g_stGlobalSignalList	: ST_SignalList;		// Signal List Shared by All Stations and the HMI
	g_fbSignalManagement	: FB_SignalManagement;	// Signal Manager That Writes g_stGlobalSignalList
	
END_VAR

VAR_GLOBAL CONSTANT
	
	// Signal Limits
	c_uiFirstSignal							: UINT := 1;	// First Signal Id
	c_uiMaximumNumberOfSimultaneousSignals	: UINT := 10;	// Maximum Signals Shown at the Same Time
	c_uiMaximumNumberOfConfigurableSignals	: UINT := 1000;	// Highest Signal Id
	
END_VAR
