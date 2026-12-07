(*==============================================================================
	Name		: PRG_ST
	Brief		: ST Program
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 03
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// ST Program

PROGRAM PRG_ST

VAR
	
	// Operator Buttons and Safety
	xStartButton			: BOOL;	// Start Button (Hold for tMachineStartTime)
	xStopButton				: BOOL;	// Stop Button (TRUE = Pressed)
	xEmergencyOk			: BOOL;	// Emergency Stop Not Pressed (TRUE = OK)
	xSafetyBarrierClosed	: BOOL;	// Safety Barrier Closed (TRUE = OK)
	
	// Velocity Buttons
	xLowVelocityButton	: BOOL;	// Select Low Velocity
	xHighVelocityButton	: BOOL;	// Select High Velocity
	
	// Velocity Values
	iLowVelocityValue	: INT := 200;	// Low Velocity Setpoint (Also the Start Velocity)
	iHighVelocityValue	: INT := 1000;	// High Velocity Setpoint
	
	// Machine Start and Production
	xMachineReady			: BOOL;			// Low Velocity Is Set, Machine May Start
	tonStartTimer			: TON;			// Start Button Hold Timer
	tMachineStartTime		: TIME := T#2S;	// Start Button Hold Time
	tPieceProductionTime	: TIME := T#1S;	// Time to Produce One Piece
	fbBlinkPieceProduct		: BLINK;		// Piece Clock (One Pulse Per Piece)
	ctuPieceProductCount	: CTU;			// Produced Piece Counter
	wPiecesNumber			: WORD;			// Produced Pieces (From ctuPieceProductCount)
	
	// Machine Outputs
	xMachineRunning		: BOOL;		// Machine Running Output
	iMachineVelocity	: INT := 0;	// Velocity Setpoint Sent to the Machine
	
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
