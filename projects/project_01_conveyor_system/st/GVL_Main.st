(*==============================================================================
	Name		: GVL_Main
	Brief		: Main Global Variables
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 01
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Main Global Variables

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Buttons
	g_xStart	: BOOL;	// Start Button
	g_xStop		: BOOL;	// Stop Button (Stops All Conveyors and Resets the Counters)
	
	// Product Sensors
	g_xSensor1	: BOOL;	// Conveyor 1 Product Sensor
	g_xSensor2	: BOOL;	// Conveyor 2 Product Sensor
	g_xSensor3	: BOOL;	// Conveyor 3 Product Sensor
	
	// Conveyor Motors
	g_xConveyor1	: BOOL;	// Conveyor 1 Motor
	g_xConveyor2	: BOOL;	// Conveyor 2 Motor
	g_xConveyor3	: BOOL;	// Conveyor 3 Motor
	
	// Piston
	g_xPiston		: BOOL;	// Piston (Pushes When All Three Counters Are Done)
	
	// Product Counters
	g_ctuC1	: CTU;	// Conveyor 1 Product Counter (Preset 3)
	g_ctuC2	: CTU;	// Conveyor 2 Product Counter (Preset 5)
	g_ctuC3	: CTU;	// Conveyor 3 Product Counter (Preset 8)
	
	// Product Counts
	g_wVal1	: WORD;	// Conveyor 1 Product Count
	g_wVal2	: WORD;	// Conveyor 2 Product Count
	g_wVal3	: WORD;	// Conveyor 3 Product Count
	
	// Piston Hold Timer
	g_tonT1			: TON;	// Piston Hold Timer (Preset 5 Seconds)
	g_tElapsedTime	: TIME;	// Piston Hold Elapsed Time
	
END_VAR
