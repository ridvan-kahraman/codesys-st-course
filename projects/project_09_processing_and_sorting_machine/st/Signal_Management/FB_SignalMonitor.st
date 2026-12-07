(*==============================================================================
	Name		: FB_SignalMonitor
	Brief		: Signal Monitor Function Block
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Signal Monitor Function Block

FUNCTION_BLOCK FB_SignalMonitor

VAR_INPUT
	
	i_xEnable			: BOOL;	// Monitoring Window Open (Signal Must Come While TRUE)
	i_xSignalToMonitor	: BOOL;	// Signal That Must Come During the Window
	i_xReset			: BOOL;	// Fault Reset Request
	
END_VAR

VAR_OUTPUT
	
	o_xFault	: BOOL;	// Signal Did Not Come In the Window (TRUE = Fault)
	
END_VAR

VAR
	
	l_xSignalOk	: BOOL;	// Signal Came During the Window
	l_uiState	: UINT;	// Monitor Step (0 = Disabled, 10 = Monitoring)
	
END_VAR


// --- Main Logic ---

CASE (l_uiState) OF
	
	0:	// Disabled
		
		IF i_xEnable THEN
			
			l_uiState	:= 10;
			l_xSignalOk	:= FALSE;
			
		END_IF
		
	10:	// Monitoring
		
		IF i_xSignalToMonitor THEN
			
			l_xSignalOk := TRUE;
			
		END_IF
		
		IF NOT i_xEnable THEN
			
			IF NOT l_xSignalOk THEN
				
				o_xFault := TRUE;
				
			END_IF
			
			l_uiState := 0;
			
		END_IF
	
ELSE
	
	l_uiState := 0;	// Unknown State: Back to 0
	
END_CASE



// --- Reset the Fault ---

IF i_xReset THEN
	
	o_xFault := FALSE;
	
END_IF
