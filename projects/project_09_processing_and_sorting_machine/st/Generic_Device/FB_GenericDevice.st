(*==============================================================================
	Name		: FB_GenericDevice
	Brief		: Generic Device Function Block
--------------------------------------------------------------------------------
	Project		: Codesys Course Project 09
	Version		: v1.0.0
	Date		: 2026-12-05
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Generic Device Function Block

FUNCTION_BLOCK FB_GenericDevice

VAR_INPUT
	
	i_xEnableGenericDevice	: BOOL;	// Enable the FB
	
	i_xDeviceCmd	: BOOL;	// TRUE --> Enable Request, FALSE --> Disable Request
	
	i_xDeviceEnabledSensor	: BOOL;	// Enabled End Position Sensor (TRUE = Reached)
	i_xDeviceDisabledSensor	: BOOL;	// Disabled End Position Sensor (TRUE = Reached)
	
	i_eFeedbackType		: EN_FeedbackType;	// Which End Position Sensors the Device Has
	i_eActuationType	: EN_ActuationType;	// Single (Spring Return) Or Double Actuation
	
	i_tDeviceActivationTime		: TIME;	// Maximum Time to Reach the Enabled Position
	i_tDeviceDeactivationTime	: TIME;	// Maximum Time to Reach the Disabled Position
	
END_VAR

VAR_OUTPUT
	
	o_xEnableDeviceActuator		: BOOL;				// Actuator Output Toward the Enabled Position
	o_xDisableDeviceActuator	: BOOL;				// Actuator Output Toward the Disabled Position (Double Actuation)
	o_eDeviceState				: EN_DeviceState;	// Device State (Off, Enabling, Enabled, Disabling, Disabled)
	o_eDeviceFault				: EN_DeviceFault;	// Device Fault (NoFault Or the Fault Found)
	
END_VAR

VAR
	
	l_xInternalDisableFeedback	: BOOL;	// Disabled Position Reached (Sensor Or Time Based)
	l_xInternalEnableFeedback	: BOOL;	// Enabled Position Reached (Sensor Or Time Based)
	
	l_tonInternalTimer	: TON;	// Movement Timer (Activation Or Deactivation Time)
	l_xTimeOut			: BOOL;	// Movement Time Elapsed
	
END_VAR


// --- Main Logic ---

l_tonInternalTimer(
	Q	=> l_xTimeOut);



// --- Feedback Mapping ---

CASE (i_eFeedbackType) OF
	
	EN_FeedbackType.NoFeedback:
		
		l_xInternalDisableFeedback	:=
			(o_eDeviceState = EN_DeviceState.Disabled)	OR
			(o_eDeviceState = EN_DeviceState.Disabling AND l_xTimeOut);
		l_xInternalEnableFeedback	:=
			(o_eDeviceState = EN_DeviceState.Enabled)	OR
			(o_eDeviceState = EN_DeviceState.Enabling AND l_xTimeOut);
		
	EN_FeedbackType.SingleEnableFeedback:
		
		l_xInternalDisableFeedback	:=
			(o_eDeviceState = EN_DeviceState.Disabled)	OR
			(o_eDeviceState = EN_DeviceState.Disabling AND l_xTimeOut);
		l_xInternalEnableFeedback	:= i_xDeviceEnabledSensor;
		
	EN_FeedbackType.SingleDisableFeedback:
		
		l_xInternalDisableFeedback	:= i_xDeviceDisabledSensor;
		l_xInternalEnableFeedback	:=
			(o_eDeviceState = EN_DeviceState.Enabled)	OR
			(o_eDeviceState = EN_DeviceState.Enabling AND l_xTimeOut);
		
	EN_FeedbackType.DoubleFeedback:
		
		l_xInternalDisableFeedback	:= i_xDeviceDisabledSensor;
		l_xInternalEnableFeedback	:= i_xDeviceEnabledSensor;
	
ELSE
	
	// Unknown Feedback Type: No Feedback
	l_xInternalDisableFeedback	:= FALSE;
	l_xInternalEnableFeedback	:= FALSE;
	
END_CASE



// --- Generic Device State Machine ---

CASE (o_eDeviceState) OF
	
	EN_DeviceState.Off:
		
		// Reset the Timer (A Running Timer Would Report A Timeout After Re-Enable)
		l_tonInternalTimer.IN	:= FALSE;
		l_tonInternalTimer.PT	:= T#0S;
		
		IF i_xEnableGenericDevice THEN
			
			IF i_xDeviceCmd THEN
				
				o_eDeviceState := EN_DeviceState.Enabling;
				
			ELSE
				
				o_eDeviceState := EN_DeviceState.Disabling;
				
			END_IF
			
		END_IF
		
	EN_DeviceState.Disabled:
		
		// Reset the Timer
		l_tonInternalTimer.IN	:= FALSE;
		l_tonInternalTimer.PT	:= T#0S;
		
		// Enable Request
		IF i_xDeviceCmd THEN
			
			// Reset the Timer
			l_tonInternalTimer.IN	:= FALSE;
			l_tonInternalTimer.PT	:= T#0S;
			
			o_eDeviceState := EN_DeviceState.Enabling;
			
		END_IF
		
	EN_DeviceState.Enabling:
		
		// Start the Timer With the Activation Time
		l_tonInternalTimer.IN	:= TRUE;
		l_tonInternalTimer.PT	:= i_tDeviceActivationTime;
		
		IF l_xInternalEnableFeedback THEN
			
			o_eDeviceState := EN_DeviceState.Enabled;
			
		END_IF
		
		// Disable Request
		IF NOT i_xDeviceCmd THEN
			
			// Reset the Timer
			l_tonInternalTimer.IN	:= FALSE;
			l_tonInternalTimer.PT	:= T#0S;
			
			o_eDeviceState := EN_DeviceState.Disabling;
			
		END_IF
		
	EN_DeviceState.Enabled:
		
		// Reset the Timer
		l_tonInternalTimer.IN	:= FALSE;
		l_tonInternalTimer.PT	:= T#0S;
		
		// Disable Request
		IF NOT i_xDeviceCmd THEN
			
			// Reset the Timer
			l_tonInternalTimer.IN	:= FALSE;
			l_tonInternalTimer.PT	:= T#0S;
			
			o_eDeviceState := EN_DeviceState.Disabling;
			
		END_IF
		
	EN_DeviceState.Disabling:
		
		// Start the Timer With the Deactivation Time
		l_tonInternalTimer.IN	:= TRUE;
		l_tonInternalTimer.PT	:= i_tDeviceDeactivationTime;
		
		IF l_xInternalDisableFeedback THEN
			
			o_eDeviceState := EN_DeviceState.Disabled;
			
		END_IF
		
		// Enable Request
		IF i_xDeviceCmd THEN
			
			// Reset the Timer
			l_tonInternalTimer.IN	:= FALSE;
			l_tonInternalTimer.PT	:= T#0S;
			
			o_eDeviceState := EN_DeviceState.Enabling;
			
		END_IF
	
ELSE
	
	o_eDeviceState := EN_DeviceState.Off;	// Unknown State: Back to Off
	
END_CASE

IF NOT i_xEnableGenericDevice THEN
	
	o_eDeviceState := EN_DeviceState.Off;
	
END_IF



// --- Actuation Mapping ---

CASE (i_eActuationType) OF
	
	EN_ActuationType.SingleActuation:
		
		o_xEnableDeviceActuator	:= (o_eDeviceState = EN_DeviceState.Enabling) OR (o_eDeviceState = EN_DeviceState.Enabled);
		
	EN_ActuationType.DoubleActuation:
		
		o_xEnableDeviceActuator		:= (o_eDeviceState = EN_DeviceState.Enabling);
		o_xDisableDeviceActuator	:= (o_eDeviceState = EN_DeviceState.Disabling);
	
ELSE
	
	// Unknown Actuation Type: Actuators Off
	o_xEnableDeviceActuator		:= FALSE;
	o_xDisableDeviceActuator	:= FALSE;
	
END_CASE



// --- Fault Detection ---

CASE (i_eFeedbackType) OF
	
	EN_FeedbackType.NoFeedback:
		
		o_eDeviceFault := EN_DeviceFault.NoFault;
		
	EN_FeedbackType.SingleDisableFeedback:
		
		IF	(o_eDeviceState = EN_DeviceState.Disabled AND NOT i_xDeviceDisabledSensor)					OR
			(o_eDeviceState = EN_DeviceState.Enabling AND i_xDeviceDisabledSensor AND l_xTimeOut)		OR
			(o_eDeviceState = EN_DeviceState.Enabled AND i_xDeviceDisabledSensor)						OR
			(o_eDeviceState = EN_DeviceState.Disabling AND NOT i_xDeviceDisabledSensor AND l_xTimeOut)	THEN
			
			o_eDeviceFault := EN_DeviceFault.GenericFault;
			
		ELSE
			
			o_eDeviceFault := EN_DeviceFault.NoFault;
			
		END_IF
		
	EN_FeedbackType.SingleEnableFeedback:
		
		IF	(o_eDeviceState = EN_DeviceState.Disabled AND i_xDeviceEnabledSensor)						OR
			(o_eDeviceState = EN_DeviceState.Enabling AND NOT i_xDeviceEnabledSensor AND l_xTimeOut)	OR
			(o_eDeviceState = EN_DeviceState.Enabled AND NOT i_xDeviceEnabledSensor)					OR
			(o_eDeviceState = EN_DeviceState.Disabling AND i_xDeviceEnabledSensor AND l_xTimeOut)		THEN
			
			o_eDeviceFault := EN_DeviceFault.GenericFault;
			
		ELSE
			
			o_eDeviceFault := EN_DeviceFault.NoFault;
			
		END_IF
		
	EN_FeedbackType.DoubleFeedback:
		
		IF	(o_eDeviceState = EN_DeviceState.Disabled AND NOT i_xDeviceDisabledSensor AND NOT i_xDeviceEnabledSensor)					OR
			(o_eDeviceState = EN_DeviceState.Enabled AND i_xDeviceDisabledSensor AND i_xDeviceEnabledSensor)							OR
			(o_eDeviceState = EN_DeviceState.Disabling AND NOT i_xDeviceDisabledSensor AND NOT i_xDeviceEnabledSensor AND l_xTimeOut)	THEN
			
			o_eDeviceFault := EN_DeviceFault.DisableFeedbackFault;
			
		ELSIF	(o_eDeviceState = EN_DeviceState.Disabled AND i_xDeviceDisabledSensor AND i_xDeviceEnabledSensor)							OR
				(o_eDeviceState = EN_DeviceState.Enabled AND NOT i_xDeviceDisabledSensor AND NOT i_xDeviceEnabledSensor)					OR
				(o_eDeviceState = EN_DeviceState.Enabling AND NOT i_xDeviceDisabledSensor AND NOT i_xDeviceEnabledSensor AND l_xTimeOut)	THEN
			
			o_eDeviceFault := EN_DeviceFault.EnableFeedbackFault;
			
		ELSIF	(o_eDeviceState = EN_DeviceState.Disabled AND NOT i_xDeviceDisabledSensor AND i_xDeviceEnabledSensor)					OR
				(o_eDeviceState = EN_DeviceState.Enabling AND i_xDeviceDisabledSensor AND NOT i_xDeviceEnabledSensor AND l_xTimeOut)	OR
				(o_eDeviceState = EN_DeviceState.Enabled AND i_xDeviceDisabledSensor AND NOT i_xDeviceEnabledSensor)					OR
				(o_eDeviceState = EN_DeviceState.Disabling AND NOT i_xDeviceDisabledSensor AND i_xDeviceEnabledSensor AND l_xTimeOut)	THEN
			
			o_eDeviceFault := EN_DeviceFault.ActuatorFault;
			
		ELSE
			
			o_eDeviceFault := EN_DeviceFault.NoFault;
			
		END_IF
	
ELSE
	
	o_eDeviceFault := EN_DeviceFault.GenericFault;	// Unknown Feedback Type: Report A Fault
	
END_CASE
