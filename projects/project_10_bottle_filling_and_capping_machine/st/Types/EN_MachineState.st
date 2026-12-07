(*==============================================================================
	Name		: EN_MachineState
	Brief		: Machine State of the Bottle Filling and Capping Line
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 10
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Machine State of the Bottle Filling and Capping Line

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_MachineState :
(
	
	Stopped		:=	0,	// Line Stopped, Ready to Start
	Running		:=	1,	// Line Running, Stations Work Bottles
	Stopping	:=	2,	// Stop Requested, Stations Finish Their Bottle
	Fault		:=	3	// Fault or Emergency Stop, Reset Needed
	
)USINT;
END_TYPE
