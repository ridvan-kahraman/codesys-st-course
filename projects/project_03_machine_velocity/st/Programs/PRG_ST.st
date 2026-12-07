(*******************************************************************************
* Name		: PRG_ST
* Project	: Codesys Course Project 03
* Brief		: ST Program
* Version	: v1.0.0
* Date		: 2026-12-05
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// ST Program

PROGRAM PRG_ST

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


// --- Initialization Procedure ---

IF iLowVelocityValue <> INT#0 THEN
	
	iMachineVelocity	:= iLowVelocityValue;
	xMachineReady		:= TRUE;
	
ELSE
	
	iMachineVelocity	:= iLowVelocityValue;
	xMachineReady		:= FALSE;
	
END_IF



// --- Machine Activation and Deactivation ---

// Start Button Held for the Start Time With All Permissives Given
tonStartTimer(
	IN	:=	xMachineReady			AND
			xSafetyBarrierClosed	AND
			xEmergencyOk			AND
			xStartButton			AND
			NOT xStopButton,
	PT	:= tMachineStartTime);

IF tonStartTimer.Q THEN
	
	xMachineRunning := TRUE;
	
ELSIF	xStopButton					OR
		NOT xEmergencyOk			OR
		NOT xSafetyBarrierClosed	OR
		NOT xMachineReady			THEN
	
	xMachineRunning := FALSE;
	
END_IF



// --- Machine Velocity Management ---

IF xHighVelocityButton AND NOT xLowVelocityButton THEN
	
	iMachineVelocity := iHighVelocityValue;
	
ELSIF xLowVelocityButton AND NOT xHighVelocityButton THEN
	
	iMachineVelocity := iLowVelocityValue;
	
END_IF



// --- Piece Counting ---

// One Piece Per Blink Period While the Machine Runs
ctuPieceProductCount(
	CU		:= fbBlinkPieceProduct.OUT,
	RESET	:= NOT xMachineRunning,
	PV		:= WORD#0,
	CV		=> wPiecesNumber);

fbBlinkPieceProduct(
	ENABLE		:= xMachineRunning,
	TIMELOW		:= tPieceProductionTime / DINT#2,
	TIMEHIGH	:= tPieceProductionTime / DINT#2);
