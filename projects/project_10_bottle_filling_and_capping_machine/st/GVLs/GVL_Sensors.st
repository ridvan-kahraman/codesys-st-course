(*==============================================================================
	Name		: GVL_Sensors
	Brief		: Sensors of the Filling and Capping Line
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 10
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Sensors of the Filling and Capping Line

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Filling Station
	g_xBottleAtFill	: BOOL;		// Bottle In Front of the Fill Stopper (Photo Eye)
	g_xNozzleUp		: BOOL;		// Filling Nozzle In Upper End Position
	g_xNozzleDown	: BOOL;		// Filling Nozzle In Lower End Position
	g_xLevelHigh	: BOOL;		// Bottle Full (Level Sensor on the Nozzle)
	
	// Capping Station
	g_xBottleAtCap	: BOOL;		// Bottle In Front of the Cap Stopper (Photo Eye)
	g_xCapperUp		: BOOL;		// Capping Head In Upper End Position
	g_xCapperDown	: BOOL;		// Capping Head In Lower End Position
	g_xCapAvailable	: BOOL;		// Cap Ready In the Capping Head (Magazine Not Empty)
	
	// Line Exit
	g_xBottleAtExit		: BOOL;		// Finished Bottle at the Line Exit (Photo Eye)
	
END_VAR
