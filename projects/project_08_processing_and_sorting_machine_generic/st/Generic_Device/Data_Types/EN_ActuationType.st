(*******************************************************************************
* Name		: EN_ActuationType
* Project	: Codesys Course Project 08
* Brief		: Actuation Type Enumeration
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Actuation Type Enumeration

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_ActuationType :
(
	
	NoActuation		:=	0,	// No Actuation
	SingleActuation	:=	10,	// Single Actuation
	DoubleActuation	:=	20	// Double Actuation
	
)INT;
END_TYPE
