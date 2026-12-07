(*******************************************************************************
* Name		: EN_SignalType
* Project	: Codesys Course Project 09
* Brief		: Signal Type Enumeration
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Signal Type Enumeration

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_SignalType :
(
	
	None	:=	0,	// None
	Message	:=	10,	// Message
	Warning	:=	20,	// Warning
	Alarm	:=	30	// Alarm
	
)INT;
END_TYPE
