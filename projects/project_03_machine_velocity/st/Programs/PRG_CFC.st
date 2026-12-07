(*******************************************************************************
* Name		: PRG_CFC
* Project	: Codesys Course Project 03
* Brief		: CFC Program
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// CFC Program

PROGRAM PRG_CFC

VAR
	
	// Operator Buttons and Safety
	xStartButton			: BOOL;			// Start Button
	xStopButton				: BOOL;			// Stop Button
	xEmergencyOk			: BOOL;			// Emergency Ok
	xSafetyBarrierClosed	: BOOL;			// Safety Barrier Closed
	
	// Velocity Buttons
	xLowVelocityButton	: BOOL;			// Low Velocity Button
	xHighVelocityButton	: BOOL;			// High Velocity Button
	
	// Velocity Values
	iLowVelocityValue	: INT := 200;	// Low Velocity Value
	iHighVelocityValue	: INT := 1000;	// High Velocity Value
	
	// Internal
	
	// Machine Start and Production
	xMachineReady			: BOOL;			// Machine Ready
	tonStartTimer			: TON;			// Start Timer
	tMachineStartTime		: TIME := T#2S;	// Machine Start Time
	tPieceProductionTime	: TIME := T#1S;	// Piece Production Time
	fbBlinkPieceProduct		: BLINK;		// Blink Piece Product
	ctuPieceProductCount	: CTU;			// Piece Product Count
	wPiecesNumber			: WORD;			// Pieces Number
	
	// Outputs
	
	// Machine Outputs
	xMachineRunning		: BOOL;			// Machine Running
	iMachineVelocity	: INT := 0;		// Machine Velocity
	
END_VAR
