(*==============================================================================
	Name		: EN_DeviceState
	Brief		: Device State Enumeration
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 07
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Device State Enumeration

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_DeviceState :
(
	
	Off			:=	0,	// Off
	Disabled	:=	10,	// Disabled
	Enabling	:=	20,	// Enabling
	Enabled		:=	30,	// Enabled
	Disabling	:=	40	// Disabling
	
)INT;
END_TYPE
