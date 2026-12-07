(*******************************************************************************
* Name		: EN_FeedbackType
* Project	: Codesys Course Project 07
* Brief		: Feedback Type Enumeration
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Feedback Type Enumeration

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_FeedbackType :
(
	
	NoFeedback				:=	0,	// No Feedback
	SingleEnableFeedback	:=	10,	// Single Enable Feedback
	SingleDisableFeedback	:=	20,	// Single Disable Feedback
	DoubleFeedback			:=	30	// Double Feedback
	
)INT;
END_TYPE
