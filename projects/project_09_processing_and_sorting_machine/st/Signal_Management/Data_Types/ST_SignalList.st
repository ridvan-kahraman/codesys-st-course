(*==============================================================================
	Name		: ST_SignalList
	Brief		: Signal List Structure
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Signal List Structure

TYPE ST_SignalList :
STRUCT
	
	xAlarmsActive	: BOOL;	// At Least One Alarm In the List
	xWarningsActive	: BOOL;	// At Least One Warning In the List
	xMessagesActive	: BOOL;	// At Least One Message In the List
	
	uiNumberOfActiveAlarms		: UINT;	// Alarms In the List
	uiNumberOfActiveWarnings	: UINT;	// Warnings In the List
	uiNumberOfActiveMessages	: UINT;	// Messages In the List
	
	uiNumberOfActiveSignals	: UINT;	// Signals In the List (All Types)
	
	astActiveSignals	: ARRAY[GVL_SignalManagement.c_uiFirstSignal..GVL_SignalManagement.c_uiMaximumNumberOfConfigurableSignals] OF ST_Signal;	// Signals In the List, Oldest First
	
END_STRUCT
END_TYPE
