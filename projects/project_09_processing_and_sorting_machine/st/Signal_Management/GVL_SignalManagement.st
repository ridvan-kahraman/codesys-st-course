(*******************************************************************************
* Name		: GVL_SignalManagement
* Project	: Codesys Course Project 09
* Brief		: Signal Management Global Variables
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Signal Management Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Signal List and Manager
	g_stGlobalSignalList	: ST_SignalList;		// Global Signal List
	g_fbSignalManagement	: FB_SignalManagement;	// Signal Management
	
END_VAR

VAR_GLOBAL CONSTANT
	
	// Signal Limits
	c_uiFirstSignal							: UINT := 1;	// First Signal Id
	c_uiMaximumNumberOfSimultaneousSignals	: UINT := 10;	// Maximum Number of Simultaneous Signals
	c_uiMaximumNumberOfConfigurableSignals	: UINT := 1000;	// Maximum Number of Configurable Signals
	
END_VAR
