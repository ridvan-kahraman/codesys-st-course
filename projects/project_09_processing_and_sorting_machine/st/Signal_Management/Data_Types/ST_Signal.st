(*******************************************************************************
* Name		: ST_Signal
* Project	: Codesys Course Project 09
* Brief		: Signal Structure
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Signal Structure

TYPE ST_Signal :
STRUCT
	
	sSignalName	: STRING;			// Signal Name
	uiSignalId	: UINT;				// Signal Id
	eSignalType	: EN_SignalType;	// Signal Type
	xActive		: BOOL;				// Active
	
END_STRUCT
END_TYPE
