(*==============================================================================
	Name		: PRG_Main
	Brief		: Struct (DUT) Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 08
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Struct (DUT) Example

PROGRAM PRG_Main

VAR
	
	// stMotor1 : ST_Motor;
	// stMotor2 : ST_Motor;
	astMotors	: ARRAY[EN_MotorIdx.Motor1..EN_MotorIdx.Motor10] OF ST_Motor;	// Motor Array
	
END_VAR


// --- Main Logic ---

(*
	Single Struct Variant:
	IF stMotor1.xManualStart AND stMotor2.xManualStart THEN
		
		stMotor1.xAutomaticStart := TRUE;
		
	END_IF
*)



// --- Motor 5 Starts Automatically When Motors 3 and 4 Are Started Manually ---

IF	astMotors[EN_MotorIdx.Motor3].xManualStart	AND
	astMotors[EN_MotorIdx.Motor4].xManualStart	THEN
	
	astMotors[EN_MotorIdx.Motor5].xAutomaticStart := TRUE;
	
END_IF
