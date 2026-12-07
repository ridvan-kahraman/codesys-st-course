(*==============================================================================
	Name		: FB_SignalManagement
	Brief		: Signal Management Function Block
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Signal Management Function Block

(*
	Rule 24 Exception: Signal Ids (1..1000) and Positions In the Active Signal List Are Runtime Numbers, Not Enum Values
*)

FUNCTION_BLOCK FB_SignalManagement

VAR_INPUT
	
	i_xSignalActive	: BOOL;				// Signal Condition Active (TRUE = Signal Present)
	i_sSignalName	: STRING;			// Signal Text Shown In the Signal List
	i_uiSignalId	: UINT;				// Unique Signal Id (c_uiFirstSignal..c_uiMaximumNumberOfConfigurableSignals)
	i_eSignalType	: EN_SignalType;	// Signal Type (Message, Warning Or Alarm)
	i_xAutoReset	: BOOL;				// Remove the Signal Without Reset When It Goes Inactive
	i_xReset		: BOOL;				// Reset Request (Removes Inactive Signals)
	
END_VAR

VAR_IN_OUT
	
	io_stSignalList	: ST_SignalList;	// Shared Signal List (Usually GVL_SignalManagement.g_stGlobalSignalList)
	
END_VAR

VAR
	
	// Signal Lookup Tables (Indexed by Signal Id)
	l_axActiveSignals			: ARRAY[GVL_SignalManagement.c_uiFirstSignal..GVL_SignalManagement.c_uiMaximumNumberOfConfigurableSignals] OF BOOL;	// Signal Is In the List, Indexed by Signal Id
	l_auiSignalIndexesInList	: ARRAY[GVL_SignalManagement.c_uiFirstSignal..GVL_SignalManagement.c_uiMaximumNumberOfConfigurableSignals] OF UINT;	// Position of Each Signal In the List, Indexed by Signal Id
	
	// Working Variables
	l_uiNewSignalIndex	: UINT;	// List Position for A New Signal
	l_uiIndex			: UINT;	// Loop Index Over the List Positions
	l_xSignalValid		: BOOL;	// Signal Id and Type Valid
	
END_VAR


// --- Signal Validity ---

// Signal Id Inside the Configured Range and A Real Signal Type
l_xSignalValid :=
	i_uiSignalId >= UINT#1														AND
	i_uiSignalId <= GVL_SignalManagement.c_uiMaximumNumberOfConfigurableSignals	AND
	i_eSignalType <> EN_SignalType.None;



// --- New Signal ---

// AND_THEN Skips the Array Access When the Signal Id Is Invalid
IF	l_xSignalValid																							AND_THEN
	i_xSignalActive																							AND
	NOT l_axActiveSignals[i_uiSignalId]																		AND
	io_stSignalList.uiNumberOfActiveSignals < GVL_SignalManagement.c_uiMaximumNumberOfConfigurableSignals	THEN
	
	// Activate Signal
	l_axActiveSignals[i_uiSignalId]	:= TRUE;
	
	// Update Number of Signals
	io_stSignalList.uiNumberOfActiveSignals := io_stSignalList.uiNumberOfActiveSignals + UINT#1;
	
	CASE (i_eSignalType) OF
		
		EN_SignalType.Alarm:
			
			io_stSignalList.uiNumberOfActiveAlarms	:= io_stSignalList.uiNumberOfActiveAlarms + UINT#1;
			l_uiNewSignalIndex						:= io_stSignalList.uiNumberOfActiveAlarms;
			
		EN_SignalType.Warning:
			
			io_stSignalList.uiNumberOfActiveWarnings	:= io_stSignalList.uiNumberOfActiveWarnings + UINT#1;
			l_uiNewSignalIndex							:= io_stSignalList.uiNumberOfActiveAlarms + io_stSignalList.uiNumberOfActiveWarnings;
			
		EN_SignalType.Message:
			
			io_stSignalList.uiNumberOfActiveMessages	:= io_stSignalList.uiNumberOfActiveMessages + UINT#1;
			l_uiNewSignalIndex							:= io_stSignalList.uiNumberOfActiveSignals;
		
	ELSE
		
		l_uiNewSignalIndex := io_stSignalList.uiNumberOfActiveSignals;	// Unknown Signal Type: Last Position
		
	END_CASE
	
	// Reorder List After the New Signal
	FOR l_uiIndex := io_stSignalList.uiNumberOfActiveSignals TO l_uiNewSignalIndex + UINT#1 BY INT#-1 DO
		
		io_stSignalList.astActiveSignals[l_uiIndex]											:= io_stSignalList.astActiveSignals[l_uiIndex - UINT#1];
		l_auiSignalIndexesInList[io_stSignalList.astActiveSignals[l_uiIndex].uiSignalId]	:= l_uiIndex;
		
	END_FOR
	
	// Add Signal to the List In the Correct Index
	io_stSignalList.astActiveSignals[l_uiNewSignalIndex].sSignalName		:= i_sSignalName;
	io_stSignalList.astActiveSignals[l_uiNewSignalIndex].uiSignalId			:= i_uiSignalId;
	io_stSignalList.astActiveSignals[l_uiNewSignalIndex].eSignalType		:= i_eSignalType;
	io_stSignalList.astActiveSignals[l_uiNewSignalIndex].xActive			:= TRUE;
	
	l_auiSignalIndexesInList[i_uiSignalId] := l_uiNewSignalIndex;
	
END_IF



// --- Reset Signal ---

// AND_THEN Skips the Array Access When the Signal Id Is Invalid
IF	l_xSignalValid					AND_THEN
	NOT i_xSignalActive				AND
	l_axActiveSignals[i_uiSignalId]	AND
	(i_xReset OR i_xAutoReset)		THEN
	
	// Reorder the List
	FOR l_uiIndex := l_auiSignalIndexesInList[i_uiSignalId] TO io_stSignalList.uiNumberOfActiveSignals - UINT#1 DO
		
		io_stSignalList.astActiveSignals[l_uiIndex]											:= io_stSignalList.astActiveSignals[l_uiIndex + UINT#1];
		l_auiSignalIndexesInList[io_stSignalList.astActiveSignals[l_uiIndex].uiSignalId]	:= l_uiIndex;
		
	END_FOR
	
	// Update Number of Signals
	io_stSignalList.uiNumberOfActiveSignals := io_stSignalList.uiNumberOfActiveSignals - UINT#1;
	
	CASE (i_eSignalType) OF
		
		EN_SignalType.Alarm:
			
			io_stSignalList.uiNumberOfActiveAlarms	:= io_stSignalList.uiNumberOfActiveAlarms - UINT#1;
			l_uiNewSignalIndex						:= io_stSignalList.uiNumberOfActiveAlarms;
			
		EN_SignalType.Warning:
			
			io_stSignalList.uiNumberOfActiveWarnings	:= io_stSignalList.uiNumberOfActiveWarnings - UINT#1;
			l_uiNewSignalIndex							:= io_stSignalList.uiNumberOfActiveAlarms + io_stSignalList.uiNumberOfActiveWarnings;
			
		EN_SignalType.Message:
			
			io_stSignalList.uiNumberOfActiveMessages	:= io_stSignalList.uiNumberOfActiveMessages - UINT#1;
			l_uiNewSignalIndex							:= io_stSignalList.uiNumberOfActiveSignals;
		
	ELSE
		
		l_uiNewSignalIndex := io_stSignalList.uiNumberOfActiveSignals;	// Unknown Signal Type: Last Position
		
	END_CASE
	
	// Clear the Freed Last Slot (Count Was Just Decremented, so Index Stays Inside the Array)
	io_stSignalList.astActiveSignals[io_stSignalList.uiNumberOfActiveSignals + UINT#1].sSignalName	:= '';
	io_stSignalList.astActiveSignals[io_stSignalList.uiNumberOfActiveSignals + UINT#1].uiSignalId		:= UINT#0;
	io_stSignalList.astActiveSignals[io_stSignalList.uiNumberOfActiveSignals + UINT#1].eSignalType	:= EN_SignalType.None;
	io_stSignalList.astActiveSignals[io_stSignalList.uiNumberOfActiveSignals + UINT#1].xActive		:= FALSE;
	
	// Deactivate the Signal
	l_axActiveSignals[i_uiSignalId]			:= FALSE;
	l_auiSignalIndexesInList[i_uiSignalId]	:= UINT#0;
	
END_IF



// --- Signal Summary ---

io_stSignalList.xAlarmsActive	:= io_stSignalList.uiNumberOfActiveAlarms > UINT#0;
io_stSignalList.xWarningsActive	:= io_stSignalList.uiNumberOfActiveWarnings > UINT#0;
io_stSignalList.xMessagesActive	:= io_stSignalList.uiNumberOfActiveMessages > UINT#0;
