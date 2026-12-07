(*==============================================================================
	Name		: PRG_Main
	Brief		: Visualization Example
--------------------------------------------------------------------------------
	Project		: Codesys Course Example 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Visualization Example

PROGRAM PRG_Main

VAR
	
	// Motors
	astMotors	: ARRAY[EN_MotorIdx.Motor1..EN_MotorIdx.Motor3] OF ST_Motor;	// Motor Array
	
END_VAR


// --- Motor 3 Runs Automatically While Motors 1 and 2 Are Started Manually ---

IF	astMotors[EN_MotorIdx.Motor1].xManualStart	AND
	astMotors[EN_MotorIdx.Motor2].xManualStart	THEN
	
	astMotors[EN_MotorIdx.Motor3].xAutomaticStart := TRUE;
	
ELSE
	
	astMotors[EN_MotorIdx.Motor3].xAutomaticStart := FALSE;
	
END_IF
