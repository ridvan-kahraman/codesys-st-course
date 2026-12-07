(*******************************************************************************
* Name		: ST_SignalList
* Project	: Codesys Course Project 09
* Brief		: Signal List Structure
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Signal List Structure

TYPE ST_SignalList :
STRUCT
	
	xAlarmsActive	: BOOL;																// Alarms Active
	xWarningsActive	: BOOL;																// Warnings Active
	xMessagesActive	: BOOL;																// Messages Active
	
	uiNumberOfActiveAlarms		: UINT;																// Number of Active Alarms
	uiNumberOfActiveWarnings	: UINT;																// Number of Active Warnings
	uiNumberOfActiveMessages	: UINT;																// Number of Active Messages
	
	uiNumberOfActiveSignals		: UINT;																// Number of Active Signals
	
	astActiveSignals				: ARRAY[GVL_SignalManagement.c_uiFirstSignal..GVL_SignalManagement.c_uiMaximumNumberOfConfigurableSignals] OF ST_Signal;	// Active Signals
	
END_STRUCT
END_TYPE
