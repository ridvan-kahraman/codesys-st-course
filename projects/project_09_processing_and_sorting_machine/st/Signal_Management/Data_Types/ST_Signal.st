(*==============================================================================
	Name		: ST_Signal
	Brief		: Signal Structure
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Signal Structure

TYPE ST_Signal :
STRUCT
	
	sSignalName	: STRING;			// Signal Text
	uiSignalId	: UINT;				// Unique Signal Id
	eSignalType	: EN_SignalType;	// Signal Type (Message, Warning Or Alarm)
	xActive		: BOOL;				// Signal Condition Still Active
	
END_STRUCT
END_TYPE
