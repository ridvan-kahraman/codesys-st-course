(*==============================================================================
	Name		: GVL_Counter
	Brief		: Global Counter Variables
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 17
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Global Counter Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Shared Counter Values
	g_iNum1	: INT;	// Copy of the Counter
	g_iNum2	: INT;	// Counter + 1000 (From PRG_AddOffset)
	
END_VAR
