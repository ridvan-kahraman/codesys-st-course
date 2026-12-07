(*==============================================================================
	Name		: EN_DeviceFault
	Brief		: Device Fault Enumeration
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 08
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Device Fault Enumeration

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_DeviceFault :
(
	
	NoFault					:=	0,	// No Fault
	EnableFeedbackFault		:=	10,	// Enable Feedback Fault
	DisableFeedbackFault	:=	20,	// Disable Feedback Fault
	ActuatorFault			:=	30,	// Actuator Fault
	GenericFault			:=	40	// Generic Fault
	
)INT;
END_TYPE
