(*==============================================================================
	Name		: ST_Motor
	Brief		: Motor Command Data
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Motor Command Data

TYPE ST_Motor :
STRUCT
	
	xManualStart	: BOOL;	// Started by the Operator
	xAutomaticStart	: BOOL;	// Started by the Program
	xStop			: BOOL;	// Stop Command
	xReset			: BOOL;	// Fault Reset Command
	
END_STRUCT
END_TYPE
