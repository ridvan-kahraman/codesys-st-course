(*==============================================================================
	Name		: EN_StationState
	Brief		: Enum Station State Enumeration
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Enum Station State Enumeration

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_StationState :
(
	
	NotRunning	:=	0,	// Not Running
	Running		:=	10,	// Running
	Stopping	:=	20,	// Stopping
	Holding		:=	30,	// Holding
	Fault		:=	40	// Fault
	
)INT;
END_TYPE
