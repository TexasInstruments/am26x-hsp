classdef EPWM_Callbacks
    % EPWM_Callbacks  Shared mask parameter callbacks for all EPWM blocks.
    %                 Used by AM261X, AM263X, and AM263PX devices.
    %
    % ROLE IN THE ARCHITECTURE
    % ========================
    % Single shared callbacks class used by all EPWM device variants.
    % EPWM_SetCallbacks auto-registers only the methods that match
    % parameters present on each device block - so device-specific
    % params (e.g. MDL/ICL/GlobalLoad absent on AM263X) are simply
    % never registered without any conditional logic needed here.
    %
    %   EPWM_Callbacks.m  <-- THIS FILE
    %       Handles all mask parameter callbacks. Called directly by Simulink
    %       when the user changes a parameter value in the mask dialog.
    %       Responsibilities:
    %         - Show/hide dependent parameters based on current settings
    %       All callbacks are VISIBILITY-ONLY. None call MaskInit directly.
    %       Port switching (Ground<->Inport) and encoding happen in MaskInit
    %       which runs from the mask InitFcn when the user clicks Apply/OK.
    %
    %   EPWM_AM261X_MaskInit.m
    %       Called ONLY from the mask InitFcn (Apply/OK context).
    %       Reads all 500+ mask parameters, converts string values to integer
    %       enum codes, packs everything into EncodedParams, and switches
    %       port blocks (Ground<->Inport) via replace_block.
    %       replace_block only works correctly in this InitFcn context.
    %
    %   EPWM_AM261X_Core.m  (inner MATLAB System Object - EPWM_Core block)
    %       Has one property: EncodedParams (string). On code generation,
    %       setupImpl() unpacks EncodedParams and calls the C driver setup
    %       functions (epwm_timebase_setup, epwm_xcmp_setup, etc.) via
    %       coder.ceval() using structs defined in MW_EPWM.h.
    %
    %   EPWM_AM261X.m  (reference System Object - NOT used at runtime)
    %       Design specification only. isInactivePropertyImpl() in this file
    %       is the source of truth for all visibility rules implemented here.
    %       When adding new parameters, check this file first.
    %
    %   EPWM_AM261X_SetCallbacks.m  (one-time setup utility)
    %       Programmatically assigns all callback expressions to mask
    %       parameters in the library block. Run once after any change to
    %       the callback registration (not needed for logic changes here).
    %
    % CALLBACK TYPES
    % ==============
    % ALL callbacks in this file are VISIBILITY-ONLY. None call MaskInit.
    %
    % This is because replace_block() (used for Ground<->Inport switching)
    % can only be called from the mask InitFcn context, not from parameter
    % callbacks - even with MaskSelfModifiable = on. Calling MaskInit from
    % a callback would trigger replace_block from the wrong context and
    % cause the 'Unable to modify linked library block' error.
    %
    % The correct flow is:
    %   1. User changes a parameter
    %   2. Callback fires -> updates VISIBILITY only (this file)
    %   3. User clicks Apply/OK
    %   4. Mask InitFcn fires -> EPWM_AM261X_MaskInit(gcb) runs
    %   5. MaskInit reads all params, does switch_port (replace_block),
    %      encodes all values, writes EncodedParams to inner block
    %
    % Visibility changes are saved per-block automatically by Simulink
    % so they persist without needing MaskInit to run.
    %
    % XCMP VISIBILITY
    % ===============
    % XCMP has the most complex visibility logic in the block. All XCMP
    % callbacks funnel into visOnly_updateXCMPVisibility() which implements
    % the full per-register granular visibility matching the reference
    % EPWM_AM261X.m isInactivePropertyImpl() logic:
    %   - XCMP1-4 visibility: controlled by Allocate_XCMP_CMPA (index >= k)
    %   - XCMP5-8 visibility: controlled by Enable_Split_XCMP and
    %     Allocate_XCMP_CMPB (split mode) or Allocate_XCMP_CMPA (no split)
    %   - Shadow sets: filtered by Shadow_Level (zero/one/two/three)
    %   - Dialog vs Port: controlled by SpecifyXCMPActive/Shadow1/2/3
    %
    % DESIGN RULES
    % ============
    %   1. All callbacks read/write the OUTER mask only. Never touch inner mask.
    %   2. Default visibility state is saved in the block
    %   4. Callbacks only call other callbacks when there is a genuine dependency
    %      chain (e.g. Use_Edge_Filter must re-evaluate its sub-callbacks).

    %  Copyright (C) 2024-2026 Texas Instruments Incorporated
    %
    %  Redistribution and use in source and binary forms, with or without
    %  modification, are permitted provided that the following conditions
    %  are met:
    %
    %    Redistributions of source code must retain the above copyright
    %    notice, this list of conditions and the following disclaimer.
    %
    %    Redistributions in binary form must reproduce the above copyright
    %    notice, this list of conditions and the following disclaimer in the
    %    documentation and/or other materials provided with the
    %    distribution.
    %
    %    Neither the name of Texas Instruments Incorporated nor the names of
    %    its contributors may be used to endorse or promote products derived
    %    from this software without specific prior written permission.
    %
    %  THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
    %  "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
    %  LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
    %  A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
    %  OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
    %  SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
    %  LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
    %  DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
    %  THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
    %  (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
    %  OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

    methods (Static)

        %% ================================================================
        %  HELPER
        %% ================================================================

        function setVis(msk, name, isVisible)
            % Set visibility of a single outer mask parameter by name.
            % Silently skips if the parameter does not exist.
            p = msk.getParameter(name);
            if ~isempty(p)
                if isVisible
                    p.Visible = 'on';
                else
                    p.Visible = 'off';
                end
            end
        end

        function setVisMany(msk, names, isVisible)
            % Set visibility of multiple parameters to the same value.
            for k = 1:numel(names)
                EPWM_Callbacks.setVis(msk, names{k}, isVisible);
            end
        end

        function v = getVal(msk, name)
            % Get string value of an outer mask parameter.
            p = msk.getParameter(name);
            if isempty(p), v = ''; return; end
            v = p.Value;
        end

        function b = isOn(msk, name)
            % Returns true if checkbox param is 'on'.
            b = strcmp(EPWM_Callbacks.getVal(msk, name), 'on');
        end

        function b = isInputPort(msk, name)
            % Returns true if a SpecifyXxx param is set to Input Port.
            v = EPWM_Callbacks.getVal(msk, name);
            b = contains(v, 'Input Port') || contains(v, 'Input port');
        end

        function s = getStr(msk, name)
            % Returns the string value of a parameter.
            s = EPWM_Callbacks.getVal(msk, name);
        end

        %% ================================================================
        %  PORT SWITCHING
        %% ================================================================

        function switch_port(blk, blkName, enablePort)
            % Toggle a named block inside EPWM_W1 between Ground and Inport.
            % Uses the replace_block(fullpath, oldType, newType) syntax which
            % works correctly on MaskSelfModifiable library-linked blocks.
            blkPath = [blk '/' blkName];
            try
                currentType = get_param(blkPath, 'BlockType');
            catch
                return;
            end
            if enablePort
                if strcmp(currentType, 'Ground')
                    replace_block([blk '/' blkName], currentType, 'Inport', 'noprompt');
                end
            else
                if strcmp(currentType, 'Inport')
                    replace_block([blk '/' blkName], currentType, 'Ground', 'noprompt');
                end
            end
        end

        %% ================================================================
        %  TIME BASE
        %% ================================================================

        function SpecifyTimerPeriod(blk)
            % Visibility only - port switching happens in InitFcn via MaskInit
            msk = Simulink.Mask.get(blk);
            via_port = EPWM_Callbacks.isInputPort(msk, 'SpecifyTimerPeriod');
            EPWM_Callbacks.setVis(msk, 'Timer_Period',        ~via_port);
            EPWM_Callbacks.setVis(msk, 'Timer_Initial_Period',  via_port);
        end

        function Phase_Shift_Load_Enable(blk)
            % Shows Phase_Shift_Value only when phase shift is enabled.
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Phase_Shift_Load_Enable');
            EPWM_Callbacks.setVis(msk, 'Phase_Shift_Value', en);
        end

        %% ================================================================
        %  COUNTER COMPARE - port-affecting callbacks
        %% ================================================================

        function SpecifyCMPAVia(blk)
            % Visibility only - port switching happens in InitFcn via MaskInit
            msk = Simulink.Mask.get(blk);
            via_port = EPWM_Callbacks.isInputPort(msk, 'SpecifyCMPAVia');
            EPWM_Callbacks.setVis(msk, 'CMPAValue',         ~via_port);
            EPWM_Callbacks.setVis(msk, 'CMPA_Initial_Value',  via_port);
        end

        function SpecifyCMPBVia(blk)
            msk = Simulink.Mask.get(blk);
            via_port = EPWM_Callbacks.isInputPort(msk, 'SpecifyCMPBVia');
            EPWM_Callbacks.setVis(msk, 'CMPBValue',         ~via_port);
            EPWM_Callbacks.setVis(msk, 'CMPB_Initial_Value',  via_port);
        end

        function SpecifyCMPCVia(blk)
            msk = Simulink.Mask.get(blk);
            via_port = EPWM_Callbacks.isInputPort(msk, 'SpecifyCMPCVia');
            EPWM_Callbacks.setVis(msk, 'CMPCValue',         ~via_port);
            EPWM_Callbacks.setVis(msk, 'CMPC_Initial_Value',  via_port);
        end

        function SpecifyCMPDVia(blk)
            msk = Simulink.Mask.get(blk);
            via_port = EPWM_Callbacks.isInputPort(msk, 'SpecifyCMPDVia');
            EPWM_Callbacks.setVis(msk, 'CMPDValue',         ~via_port);
            EPWM_Callbacks.setVis(msk, 'CMPD_Initial_Value',  via_port);
        end

        %% ================================================================
        %  COUNTER COMPARE - link visibility callbacks
        %% ================================================================

        function Enable_LinkCounterCMPA(blk)
            % Show/hide ePWMLinkCMPA based on whether CMPA linking is enabled.
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_LinkCounterCMPA');
            EPWM_Callbacks.setVis(msk, 'ePWMLinkCMPA', en);
        end

        function Enable_LinkCounterCMPB(blk)
            % Show/hide ePWMLinkCMPB based on whether CMPB linking is enabled.
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_LinkCounterCMPB');
            EPWM_Callbacks.setVis(msk, 'ePWMLinkCMPB', en);
        end

        function Enable_LinkCounterCMPC(blk)
            % Show/hide ePWMLinkCMPC based on whether CMPC linking is enabled.
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_LinkCounterCMPC');
            EPWM_Callbacks.setVis(msk, 'ePWMLinkCMPC', en);
        end

        function Enable_LinkCounterCMPD(blk)
            % Show/hide ePWMLinkCMPD based on whether CMPD linking is enabled.
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_LinkCounterCMPD');
            EPWM_Callbacks.setVis(msk, 'ePWMLinkCMPD', en);
        end

        %% ================================================================
        %  COUNTER COMPARE - shadow load mode visibility
        %% ================================================================

        function Enable_Shadow_Load_CMPA(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_Shadow_Load_CMPA');
            EPWM_Callbacks.setVis(msk, 'SHDWAMODE', en);
        end

        function Enable_Shadow_Load_CMPB(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_Shadow_Load_CMPB');
            EPWM_Callbacks.setVis(msk, 'SHDWBMODE', en);
        end

        function Enable_Shadow_Load_CMPC(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_Shadow_Load_CMPC');
            EPWM_Callbacks.setVis(msk, 'SHDWCMODE', en);
        end

        function Enable_Shadow_Load_CMPD(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_Shadow_Load_CMPD');
            EPWM_Callbacks.setVis(msk, 'SHDWDMODE', en);
        end

        %% ================================================================
        %  ACTION QUALIFIER - shadow mode event visibility
        %% ================================================================

        function Enable_ePWMXA_Shadow_Mode(blk)
            % ePWMXAShadowLoadEvent only visible when EPWMXA shadow mode is on.
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_ePWMXA_Shadow_Mode');
            EPWM_Callbacks.setVis(msk, 'ePWMXAShadowLoadEvent', en);
        end

        function Enable_ePWMXB_Shadow_Mode(blk)
            % ePWMXBShadowLoadEvent only visible when EPWMXB shadow mode is on.
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_ePWMXB_Shadow_Mode');
            EPWM_Callbacks.setVis(msk, 'ePWMXBShadowLoadEvent', en);
        end

        %% ================================================================
        %  CHOPPER
        %% ================================================================

        function Use_Chopper(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Use_Chopper');
            EPWM_Callbacks.setVisMany(msk, ...
                {'ChopperDutyCycle','ChopperFrequency','ChopperFirstPulseWidth'}, en);
        end

        %% ================================================================
        %  TRIP ZONE
        %% ================================================================

        function Use_Advanced_EPWM_Trip_Zone_Actions(blk)
            msk = Simulink.Mask.get(blk);
            adv = EPWM_Callbacks.isOn(msk, 'Use_Advanced_EPWM_Trip_Zone_Actions');
            % Simple mode fields
            EPWM_Callbacks.setVisMany(msk, ...
                {'TZAEvent','TZBEvent','DCAEVT1Event','DCAEVT2Event', ...
                'DCBEVT1Event','DCBEVT2Event'}, ~adv);
            % Advanced mode fields
            EPWM_Callbacks.setVisMany(msk, ...
                {'TZBDEvent','TZBUEvent','TZADEvent','TZAUEvent', ...
                'DCAEVT1UEvent','DCAEVT1DEvent','DCAEVT2UEvent','DCAEVT2DEvent', ...
                'DCBEVT1UEvent','DCBEVT1DEvent','DCBEVT2UEvent','DCBEVT2DEvent'}, adv);
        end

        %% ================================================================
        %  DEAD BAND
        %% ================================================================

        function Enable_Rising_Edge_Delay(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_Rising_Edge_Delay');
            EPWM_Callbacks.setVis(msk, 'Rising_Edge_Delay_Value', en);
        end

        function Enable_Falling_Edge_Delay(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_Falling_Edge_Delay');
            EPWM_Callbacks.setVis(msk, 'Falling_Edge_Delay_Value', en);
        end

        function Enable_Deadband_Control_Global_Load(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_Deadband_Control_Global_Load');
            EPWM_Callbacks.setVis(msk, 'DeadbandGlobalLoad', en);
        end

        function EnableDeadbandControlShadowMode(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'EnableDeadbandControlShadowMode');
            EPWM_Callbacks.setVis(msk, 'DeadbandControlShadowMode', en);
        end

        function Enable_RED_Global_Load(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_RED_Global_Load');
            EPWM_Callbacks.setVis(msk, 'REDGlobalLoadRegister', en);
        end

        function Enable_RED_Shadow_Mode(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_RED_Shadow_Mode');
            EPWM_Callbacks.setVis(msk, 'REDShadowLoadEvent', en);
        end

        function Enable_FED_Global_Load(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_FED_Global_Load');
            EPWM_Callbacks.setVis(msk, 'FEDGlobalLoadRegister', en);
        end

        function Enable_FED_Shadow_Mode(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_FED_Shadow_Mode');
            EPWM_Callbacks.setVis(msk, 'FEDShadowLoadEvent', en);
        end

        %% ================================================================
        %  EVENT TRIGGER
        %% ================================================================

        function Enable_EPWM_Interrupt(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_EPWM_Interrupt');
            EPWM_Callbacks.setVisMany(msk, ...
                {'InterruptEventSources','InterruptEventCount', ...
                'Enable_Interrupt_Event_Count_Initial_Value'}, en);
            EPWM_Callbacks.Enable_Interrupt_Event_Count_Initial_Value(blk);
            EPWM_Callbacks.InterruptEventSources(blk);
        end

        function InterruptEventSources(blk)
            % Mixed event checkboxes only visible when interrupt enabled
            % AND source is 'Time base counter based on mixed events'.
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_EPWM_Interrupt');
            isMixed = en && isequal(EPWM_Callbacks.getStr(msk,'InterruptEventSources'), ...
                'Time base counter based on mixed events');
            EPWM_Callbacks.setVisMany(msk, ...
                {'EventTrigger_MixedEvent_TBCTRZero','EventTrigger_MixedEvent_TBCTRPrd', ...
                'EventTrigger_MixedEvent_TBCTRCMPA_Inc','EventTrigger_MixedEvent_TBCTRCMPA_Dec', ...
                'EventTrigger_MixedEvent_TBCTRCMPB_Inc','EventTrigger_MixedEvent_TBCTRCMPB_Dec', ...
                'EventTrigger_MixedEvent_TBCTRCMPC_Inc','EventTrigger_MixedEvent_TBCTRCMPC_Dec', ...
                'EventTrigger_MixedEvent_TBCTRCMPD_Inc','EventTrigger_MixedEvent_TBCTRCMPD_Dec', ...
                'EventTrigger_MixedEvent_DCxEVT1'}, isMixed);
        end

        function Enable_Interrupt_Event_Count_Initial_Value(blk)
            msk   = Simulink.Mask.get(blk);
            intOn = EPWM_Callbacks.isOn(msk, 'Enable_EPWM_Interrupt');
            en    = intOn && EPWM_Callbacks.isOn(msk, 'Enable_Interrupt_Event_Count_Initial_Value');
            EPWM_Callbacks.setVis(msk, 'InterruptEventCountInitialValue', en);
        end

        function SOCA_Trigger_Enable(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'SOCA_Trigger_Enable');
            EPWM_Callbacks.setVisMany(msk, ...
                {'SOCATriggerSource','SOCATriggerEventCount', ...
                'SOCA_Trigger_Event_Count_Init_Enable'}, en);
            EPWM_Callbacks.SOCA_Trigger_Event_Count_Init_Enable(blk);
            EPWM_Callbacks.SOCATriggerSource(blk);
        end

        function SOCATriggerSource(blk)
            % SOCA mixed event checkboxes only visible when SOCA enabled
            % AND source is 'Time base counter equal to mixed event'.
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'SOCA_Trigger_Enable');
            isMixed = en && isequal(EPWM_Callbacks.getStr(msk,'SOCATriggerSource'), ...
                'Time base counter equal to mixed event');
            EPWM_Callbacks.setVisMany(msk, ...
                {'SOCATrigger_MixedEvent_TBCTRZero','SOCATrigger_MixedEvent_TBCTRPrd', ...
                'SOCATrigger_MixedEvent_TBCTRCMPA_Inc','SOCATrigger_MixedEvent_TBCTRCMPA_Dec', ...
                'SOCATrigger_MixedEvent_TBCTRCMPB_Inc','SOCATrigger_MixedEvent_TBCTRCMPB_Dec', ...
                'SOCATrigger_MixedEvent_TBCTRCMPC_Inc','SOCATrigger_MixedEvent_TBCTRCMPC_Dec', ...
                'SOCATrigger_MixedEvent_TBCTRCMPD_Inc','SOCATrigger_MixedEvent_TBCTRCMPD_Dec', ...
                'SOCATrigger_MixedEvent_DCxEVT1'}, isMixed);
        end

        function SOCA_Trigger_Event_Count_Init_Enable(blk)
            msk    = Simulink.Mask.get(blk);
            socaOn = EPWM_Callbacks.isOn(msk, 'SOCA_Trigger_Enable');
            en     = socaOn && EPWM_Callbacks.isOn(msk, 'SOCA_Trigger_Event_Count_Init_Enable');
            EPWM_Callbacks.setVis(msk, 'SOCATriggerEventCountInitValue', en);
        end

        function SOCB_Trigger_Enable(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'SOCB_Trigger_Enable');
            EPWM_Callbacks.setVisMany(msk, ...
                {'SOCBTriggerSource','SOCBTriggerEventCount', ...
                'SOCB_Trigger_Event_Count_Init_Enable'}, en);
            EPWM_Callbacks.SOCB_Trigger_Event_Count_Init_Enable(blk);
            EPWM_Callbacks.SOCBTriggerSource(blk);
        end

        function SOCBTriggerSource(blk)
            % SOCB mixed event checkboxes only visible when SOCB enabled
            % AND source is 'Time base counter equal to mixed event'.
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'SOCB_Trigger_Enable');
            isMixed = en && isequal(EPWM_Callbacks.getStr(msk,'SOCBTriggerSource'), ...
                'Time base counter equal to mixed event');
            EPWM_Callbacks.setVisMany(msk, ...
                {'SOCBTrigger_MixedEvent_TBCTRZero','SOCBTrigger_MixedEvent_TBCTRPrd', ...
                'SOCBTrigger_MixedEvent_TBCTRCMPA_Inc','SOCBTrigger_MixedEvent_TBCTRCMPA_Dec', ...
                'SOCBTrigger_MixedEvent_TBCTRCMPB_Inc','SOCBTrigger_MixedEvent_TBCTRCMPB_Dec', ...
                'SOCBTrigger_MixedEvent_TBCTRCMPC_Inc','SOCBTrigger_MixedEvent_TBCTRCMPC_Dec', ...
                'SOCBTrigger_MixedEvent_TBCTRCMPD_Inc','SOCBTrigger_MixedEvent_TBCTRCMPD_Dec', ...
                'SOCBTrigger_MixedEvent_DCxEVT1'}, isMixed);
        end

        function SOCB_Trigger_Event_Count_Init_Enable(blk)
            msk    = Simulink.Mask.get(blk);
            socbOn = EPWM_Callbacks.isOn(msk, 'SOCB_Trigger_Enable');
            en     = socbOn && EPWM_Callbacks.isOn(msk, 'SOCB_Trigger_Event_Count_Init_Enable');
            EPWM_Callbacks.setVis(msk, 'SOCBTriggerEventCountInitValue', en);
        end

        %% ================================================================
        %  HRPWM
        %% ================================================================

        function Enable_HRPWM_Support(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_HRPWM_Support');
            % These params are hidden/shown based on Enable_HRPWM_Support:
            EPWM_Callbacks.setVisMany(msk, ...
                {'Enable_Automatic_HRMSTEP_Scaling', ...
                'ControlModeChannelA','ControlModeChannelB', ...
                'HRPWMDeadbandEdgeMode'}, en);
            % HRPWMChannelAEdgeMode, HRPWMChannelBEdgeMode and
            % HRPWM_High_Resolution_Period_Enable are always visible
            % regardless of Enable_HRPWM_Support state - do not touch them here.
            % Cascade - re-evaluate dependent sub-fields
            EPWM_Callbacks.HRPWM_High_Resolution_Period_Enable(blk);
            EPWM_Callbacks.Enable_Automatic_HRMSTEP_Scaling(blk);
            EPWM_Callbacks.HRPWMChannelAEdgeMode(blk);
            EPWM_Callbacks.HRPWMChannelBEdgeMode(blk);
            EPWM_Callbacks.HRPWMDeadbandEdgeMode(blk);
            EPWM_Callbacks.visOnly_HRPWMPhaseLoad(blk);
        end

        function HRPWM_High_Resolution_Period_Enable(blk)
            % HRPWM_High_Resolution_Period_Enable checkbox is always visible.
            % But HRPWM_High_Resolution_Period (the value) only shows when
            % HRPWM support is on AND the period enable checkbox is checked.
            msk  = Simulink.Mask.get(blk);
            hrOn = EPWM_Callbacks.isOn(msk, 'Enable_HRPWM_Support');
            en   = hrOn && EPWM_Callbacks.isOn(msk, 'HRPWM_High_Resolution_Period_Enable');
            EPWM_Callbacks.setVis(msk, 'HRPWM_High_Resolution_Period', en);
        end

        function Enable_Automatic_HRMSTEP_Scaling(blk)
            % Reference isInactivePropertyImpl logic:
            %   Enable_SFO  hidden when: HRPWM off OR auto scaling off
            %   MEP_Scale   hidden when: HRPWM off OR auto scaling off OR SFO off
            %   So MEP_Scale visible only when HRPWM on AND auto scaling on AND SFO on
            %   (SFO on means using SFO library -> MEP scale is automatic -> show scale)
            msk    = Simulink.Mask.get(blk);
            hrOn   = EPWM_Callbacks.isOn(msk, 'Enable_HRPWM_Support');
            autoOn = hrOn && EPWM_Callbacks.isOn(msk, 'Enable_Automatic_HRMSTEP_Scaling');
            EPWM_Callbacks.setVis(msk, 'Enable_SFO', autoOn);
            sfoOn  = autoOn && EPWM_Callbacks.isOn(msk, 'Enable_SFO');
            % MEP_Scale shown when auto scaling on AND SFO on
            EPWM_Callbacks.setVis(msk, 'MEP_Scale', sfoOn);
        end

        function HRPWMChannelAEdgeMode(blk)
            % High_Resolution_CMPA and CMPAHRShadowToActiveLoadEvent visible
            % only when Channel A edge mode is not disabled.
            msk      = Simulink.Mask.get(blk);
            hrOn     = EPWM_Callbacks.isOn(msk, 'Enable_HRPWM_Support');
            notDisab = hrOn && ~isequal(EPWM_Callbacks.getStr(msk,'HRPWMChannelAEdgeMode'),'HRPWM is disabled');
            EPWM_Callbacks.setVis(msk, 'High_Resolution_CMPA',            notDisab);
            EPWM_Callbacks.setVis(msk, 'CMPAHRShadowToActiveLoadEvent',   notDisab);
            EPWM_Callbacks.visOnly_HRPWMPhaseLoad(blk);
        end

        function HRPWMChannelBEdgeMode(blk)
            % High_Resolution_CMPB and CMPBHRShadowToActiveLoadEvent visible
            % only when Channel B edge mode is not disabled.
            msk      = Simulink.Mask.get(blk);
            hrOn     = EPWM_Callbacks.isOn(msk, 'Enable_HRPWM_Support');
            notDisab = hrOn && ~isequal(EPWM_Callbacks.getStr(msk,'HRPWMChannelBEdgeMode'),'HRPWM is disabled');
            EPWM_Callbacks.setVis(msk, 'High_Resolution_CMPB',            notDisab);
            EPWM_Callbacks.setVis(msk, 'CMPBHRShadowToActiveLoadEvent',   notDisab);
            EPWM_Callbacks.visOnly_HRPWMPhaseLoad(blk);
        end

        function HRPWMDeadbandEdgeMode(blk)
            % RED/FED HR fields and Swap/OutputSelect depend on deadband edge mode.
            msk    = Simulink.Mask.get(blk);
            hrOn   = EPWM_Callbacks.isOn(msk, 'Enable_HRPWM_Support');
            dbMode = EPWM_Callbacks.getStr(msk, 'HRPWMDeadbandEdgeMode');
            % RED: visible unless mode is disabled or falling-only
            redVis = hrOn && ~isequal(dbMode,'HRPWM is disabled') && ...
                ~isequal(dbMode,'MEP controls falling edge delay');
            EPWM_Callbacks.setVis(msk, 'HRPWM_High_Resolution_RED',  redVis);
            EPWM_Callbacks.setVis(msk, 'ShadowActiveLoadDBREDHR',     redVis);
            % FED: visible unless mode is disabled or rising-only
            fedVis = hrOn && ~isequal(dbMode,'HRPWM is disabled') && ...
                ~isequal(dbMode,'MEP controls rising edge delay');
            EPWM_Callbacks.setVis(msk, 'HRPWM_High_Resolution_FED',  fedVis);
            EPWM_Callbacks.setVis(msk, 'ShadowActiveLoadDBFEDHR',     fedVis);
            % Swap/OutputSelect: visible when HRPWM on AND deadband not disabled
            swapVis = hrOn && ~isequal(dbMode,'HRPWM is disabled');
            EPWM_Callbacks.setVis(msk, 'Swap_A_B_Outputs',    swapVis);
            EPWM_Callbacks.setVis(msk, 'EPWMxBOutputSelect',  swapVis);
        end

        function visOnly_HRPWMPhaseLoad(blk)
            % High_Resolution_Phase_Load_Enable and HRPWM_High_Resolution_Phase
            % visible only when at least one channel edge mode is not TBPHSR.
            % Hidden when both ChannelA and ChannelB use TBPHSR mode.
            msk   = Simulink.Mask.get(blk);
            hrOn  = EPWM_Callbacks.isOn(msk, 'Enable_HRPWM_Support');
            modeA = EPWM_Callbacks.getStr(msk, 'ControlModeChannelA');
            modeB = EPWM_Callbacks.getStr(msk, 'ControlModeChannelB');
            % Phase load hidden when both channels use CMPAHR/TBPRDHR mode
            bothCMPA = isequal(modeA,'CMPAHR/CMPBHR or TBPRDHR controls MEP edge') && ...
                isequal(modeB,'CMPAHR/CMPBHR or TBPRDHR controls MEP edge');
            phaseVis = hrOn && ~bothCMPA;
            EPWM_Callbacks.setVis(msk, 'High_Resolution_Phase_Load_Enable', phaseVis);
            EPWM_Callbacks.setVis(msk, 'HRPWM_High_Resolution_Phase',       phaseVis);
        end

        %% ================================================================
        %  DIODE EMULATION
        %% ================================================================

        function Enable_DE_Mode(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_DE_Mode');
            EPWM_Callbacks.setVisMany(msk, ...
                {'DE_Mode','DE_Mode_Delay','TRIPH','TRIPL', ...
                'PWMA_Signal_DE_Mode','TRIP_ChannelA', ...
                'PWMB_Signal_DE_Mode','TRIP_ChannelB', ...
                'Bypss_DEPWM_Generation','Force_DEACTIVE', ...
                'Enable_Trip_Monitor_Mode'}, en);
            % DE_Monitor_Mode_Threshold, Decrement/Increment_step_size only
            % visible when DE enabled AND Enable_Trip_Monitor_Mode is on
            EPWM_Callbacks.Enable_Trip_Monitor_Mode(blk);
        end

        function Enable_Trip_Monitor_Mode(blk)
            msk  = Simulink.Mask.get(blk);
            deOn = EPWM_Callbacks.isOn(msk, 'Enable_DE_Mode');
            en   = deOn && EPWM_Callbacks.isOn(msk, 'Enable_Trip_Monitor_Mode');
            EPWM_Callbacks.setVisMany(msk, ...
                {'DE_Monitor_Mode_Threshold','Decrement_step_size','Increment_step_size'}, en);
        end

        %% ================================================================
        %  MDL
        %% ================================================================

        function Enable_MDLA(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_MDLA');
            EPWM_Callbacks.setVisMany(msk, ...
                {'Ref_signal_MDLA','Invert_Ref_signal_BlockA','Delay_PWMA', ...
                'Blocking_signal_PWMA','Blocking_signal_AND_OR_PWMA'}, en);
        end

        function Enable_MDLB(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_MDLB');
            EPWM_Callbacks.setVisMany(msk, ...
                {'Ref_signal_MDLB','Invert_Ref_signal_BlockB','Delay_PWMB', ...
                'Blocking_signal_PWMB','Blocking_signal_AND_OR_PWMB'}, en);
        end

        %% ================================================================
        %  ICL
        %% ================================================================

        function Enable_ICL_BlockA(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_ICL_BlockA');
            EPWM_Callbacks.setVisMany(msk, ...
                {'Select_IN3_BlockA', ...
                'BlockA_IN30_IN20_IN10','BlockA_IN30_IN20_IN11', ...
                'BlockA_IN30_IN21_IN10','BlockA_IN30_IN21_IN11', ...
                'BlockA_IN31_IN20_IN10','BlockA_IN31_IN20_IN11', ...
                'BlockA_IN31_IN21_IN10','BlockA_IN31_IN21_IN11'}, en);
        end

        function Enable_ICL_BlockB(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_ICL_BlockB');
            EPWM_Callbacks.setVisMany(msk, ...
                {'Select_IN3_BlockB', ...
                'BlockB_IN30_IN20_IN10','BlockB_IN30_IN20_IN11', ...
                'BlockB_IN30_IN21_IN10','BlockB_IN30_IN21_IN11', ...
                'BlockB_IN31_IN20_IN10','BlockB_IN31_IN20_IN11', ...
                'BlockB_IN31_IN21_IN10','BlockB_IN31_IN21_IN11'}, en);
        end

        %% ================================================================
        %  GLOBAL LOAD
        %% ================================================================

        function Enable_Global_Shadow_Active_Load(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_Global_Shadow_Active_Load');
            % Global_Load_Pulse_Section, Global_Load_Strobe_Period, Enable_OneShot_Mode
            % and Global_PWM_Load_Link shown when global load enabled.
            % Force_Load_Event is NOT here - it depends on Enable_OneShot_Mode.
            EPWM_Callbacks.setVisMany(msk, ...
                {'Global_Load_Pulse_Section','Global_Load_Strobe_Period', ...
                'Enable_OneShot_Mode','Global_PWM_Load_Link'}, en);
            EPWM_Callbacks.Enable_OneShot_Mode(blk);
        end

        function Enable_OneShot_Mode(blk)
            % Enable_Reload_OneShot_Mode and Force_Load_Event only visible
            % when global load is on AND one-shot mode is on.
            msk  = Simulink.Mask.get(blk);
            glOn = EPWM_Callbacks.isOn(msk, 'Enable_Global_Shadow_Active_Load');
            en   = glOn && EPWM_Callbacks.isOn(msk, 'Enable_OneShot_Mode');
            EPWM_Callbacks.setVis(msk, 'Enable_Reload_OneShot_Mode', en);
            EPWM_Callbacks.setVis(msk, 'Force_Load_Event',           en);
        end

        %% ================================================================
        %  DIGITAL COMPARE - visibility only (no port impact)
        %% ================================================================

        function DCAHigh(blk)
            % Show CombTrip checkboxes only when DCAHigh == 'All Trips'
            msk = Simulink.Mask.get(blk);
            allTrips = isequal(EPWM_Callbacks.getStr(msk, 'DCAHigh'), 'All Trips');
            names = {};
            for k = 1:15
                names{end+1} = sprintf('DCAHigh_CombTrip%d_Input', k); %#ok<AGROW>
            end
            EPWM_Callbacks.setVisMany(msk, names, allTrips);
        end

        function DCALow(blk)
            % Show CombTrip checkboxes only when DCALow == 'All Trips'
            msk = Simulink.Mask.get(blk);
            allTrips = isequal(EPWM_Callbacks.getStr(msk, 'DCALow'), 'All Trips');
            names = {};
            for k = 1:15
                names{end+1} = sprintf('DCALow_CombTrip%d_Input', k); %#ok<AGROW>
            end
            EPWM_Callbacks.setVisMany(msk, names, allTrips);
        end

        function DCBHigh(blk)
            % Show CombTrip checkboxes only when DCBHigh == 'All Trips'
            msk = Simulink.Mask.get(blk);
            allTrips = isequal(EPWM_Callbacks.getStr(msk, 'DCBHigh'), 'All Trips');
            names = {};
            for k = 1:15
                names{end+1} = sprintf('DCBHigh_CombTrip%d_Input', k); %#ok<AGROW>
            end
            EPWM_Callbacks.setVisMany(msk, names, allTrips);
        end

        function DCBLow(blk)
            % Show CombTrip checkboxes only when DCBLow == 'All Trips'
            msk = Simulink.Mask.get(blk);
            allTrips = isequal(EPWM_Callbacks.getStr(msk, 'DCBLow'), 'All Trips');
            names = {};
            for k = 1:15
                names{end+1} = sprintf('DCBLow_CombTrip%d_Input', k); %#ok<AGROW>
            end
            EPWM_Callbacks.setVisMany(msk, names, allTrips);
        end

        function Blanking_Window_Usage(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Blanking_Window_Usage');
            EPWM_Callbacks.setVisMany(msk, ...
                {'BlankingWindowStartEvent', 'Blanking_Window_Offset', ...
                'Blanking_Window_Length',   'Invert_Blanking_Window'}, en);
            EPWM_Callbacks.BlankingWindowStartEvent(blk);
        end

        function BlankingWindowStartEvent(blk)
            % Mixed event checkboxes only visible when blanking enabled AND
            % start event is 'Time base counter equals mixed event'.
            % Reference: hidden when start event is zero, period, or zero-or-period.
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Blanking_Window_Usage');
            src = EPWM_Callbacks.getStr(msk, 'BlankingWindowStartEvent');
            isMixed = en && isequal(src, 'Time base counter equals mixed event');
            EPWM_Callbacks.setVisMany(msk, ...
                {'BlankingWindow_MixedEvent_TBCTRZero','BlankingWindow_MixedEvent_TBCTRPrd', ...
                'BlankingWindow_MixedEvent_TBCTRCMPA_Inc','BlankingWindow_MixedEvent_TBCTRCMPA_Dec', ...
                'BlankingWindow_MixedEvent_TBCTRCMPB_Inc','BlankingWindow_MixedEvent_TBCTRCMPB_Dec', ...
                'BlankingWindow_MixedEvent_TBCTRCMPC_Inc','BlankingWindow_MixedEvent_TBCTRCMPC_Dec', ...
                'BlankingWindow_MixedEvent_TBCTRCMPD_Inc','BlankingWindow_MixedEvent_TBCTRCMPD_Dec'}, isMixed);
        end

        function Enable_DC_Counter_Capture(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Enable_DC_Counter_Capture');
            EPWM_Callbacks.setVisMany(msk, ...
                {'Enable_Counter_Capture_Shadow_Mode', 'DCCounterCaptureEnableEvent'}, en);
        end

        function Use_Edge_Filter(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Use_Edge_Filter');
            EPWM_Callbacks.setVisMany(msk, ...
                {'EdgeFilterMode', 'EdgeFilterEdgeCount', ...
                'Enable_Edge_Filter_Valley_Capture', ...
                'Select_Delayed_Output_of_Edge_Filter'}, en);
            % Cascade - re-evaluate dependent callbacks
            EPWM_Callbacks.Enable_Edge_Filter_Valley_Capture(blk);
            EPWM_Callbacks.Select_Delayed_Output_of_Edge_Filter(blk);
        end

        function Enable_Edge_Filter_Valley_Capture(blk)
            msk  = Simulink.Mask.get(blk);
            efOn = EPWM_Callbacks.isOn(msk, 'Use_Edge_Filter');
            en   = efOn && EPWM_Callbacks.isOn(msk, 'Enable_Edge_Filter_Valley_Capture');
            EPWM_Callbacks.setVisMany(msk, ...
                {'EdgeFilterCounterCaptureSignal', 'Start_Valley_Capture_Logic', ...
                'StartValleyCapture', 'StopValleyCapture'}, en);
        end

        function Select_Delayed_Output_of_Edge_Filter(blk)
            msk  = Simulink.Mask.get(blk);
            efOn = EPWM_Callbacks.isOn(msk, 'Use_Edge_Filter');
            en   = efOn && EPWM_Callbacks.isOn(msk, 'Select_Delayed_Output_of_Edge_Filter');
            EPWM_Callbacks.setVisMany(msk, ...
                {'Software_Valley_Delay_Value', 'ValleyDelayDivider'}, en);
        end

        function Use_Event_Detection(blk)
            msk = Simulink.Mask.get(blk);
            en  = EPWM_Callbacks.isOn(msk, 'Use_Event_Detection');
            % Base fields - always shown when event detection enabled
            EPWM_Callbacks.setVisMany(msk, ...
                {'Capture_Input', 'Invert_Capture_Input_Polarity', ...
                'Capture_gate',  'Capture_gate_polarity_select'}, en);
            % Combinational capture input Trip1-15: only when enabled AND
            % Capture_Input == 'All Trips'
            captInAllTrips = en && isequal(EPWM_Callbacks.getStr(msk,'Capture_Input'),'All Trips');
            captInFields = {};
            for k = 1:15
                captInFields{end+1} = sprintf('Combinational_capture_input_Trip%d', k); %#ok<AGROW>
            end
            EPWM_Callbacks.setVisMany(msk, captInFields, captInAllTrips);
            % Combinational capture gate Trip1-15: only when enabled AND
            % Capture_gate == 'All Trips'
            captGateAllTrips = en && isequal(EPWM_Callbacks.getStr(msk,'Capture_gate'),'All Trips');
            captGateFields = {};
            for k = 1:15
                captGateFields{end+1} = sprintf('Combinational_capture_gate_Trip%d', k); %#ok<AGROW>
            end
            EPWM_Callbacks.setVisMany(msk, captGateFields, captGateAllTrips);
        end

        function Capture_Input(blk)
            % Re-evaluate combinational input trip visibility when Capture_Input changes.
            EPWM_Callbacks.Use_Event_Detection(blk);
        end

        function Capture_gate(blk)
            % Re-evaluate combinational gate trip visibility when Capture_gate changes.
            EPWM_Callbacks.Use_Event_Detection(blk);
        end

        %% ================================================================
        %  XCMP - mixed: visibility + port impact
        %% ================================================================

        function Enable_XCMP_Mode(blk)
            % Visibility only - port switching + encoding happens in InitFcn
            EPWM_Callbacks.visOnly_Enable_XCMP_Mode(blk);
        end

        function Enable_Split_XCMP(blk)
            msk   = Simulink.Mask.get(blk);
            xcmp  = EPWM_Callbacks.isOn(msk, 'Enable_XCMP_Mode');
            split = xcmp && EPWM_Callbacks.isOn(msk, 'Enable_Split_XCMP');
            EPWM_Callbacks.setVis(msk, 'Allocate_XCMP_CMPB', split);
            EPWM_Callbacks.visOnly_updateXCMPVisibility(blk);
        end

        function Allocate_XCMP_CMPA(blk)
            EPWM_Callbacks.visOnly_updateXCMPVisibility(blk);
        end

        function Allocate_XCMP_CMPB(blk)
            EPWM_Callbacks.visOnly_updateXCMPVisibility(blk);
        end

        function Shadow_Level(blk)
            EPWM_Callbacks.visOnly_Enable_XCMP_Mode(blk);
        end

        function SpecifyXCMPActive(blk)
            EPWM_Callbacks.visOnly_updateXCMPVisibility(blk);
        end

        function SpecifyXCMPShadow1(blk)
            EPWM_Callbacks.visOnly_updateXCMPVisibility(blk);
        end

        function SpecifyXCMPShadow2(blk)
            EPWM_Callbacks.visOnly_updateXCMPVisibility(blk);
        end

        function SpecifyXCMPShadow3(blk)
            EPWM_Callbacks.visOnly_updateXCMPVisibility(blk);
        end

        %% ================================================================
        %  XCMP HELPERS
        %% ================================================================

        function visOnly_updateXCMPVisibility(blk)
            % Master XCMP visibility update - mirrors isInactivePropertyImpl logic
            % from EPWM_AM261X.m exactly. Called by all XCMP-related callbacks.
            msk = Simulink.Mask.get(blk);
            sv  = @(n,v) EPWM_Callbacks.setVis(msk, n, v);

            xcmp      = EPWM_Callbacks.isOn(msk, 'Enable_XCMP_Mode');
            split     = xcmp && EPWM_Callbacks.isOn(msk, 'Enable_Split_XCMP');
            cmpA      = EPWM_Callbacks.getStr(msk, 'Allocate_XCMP_CMPA');
            cmpB      = EPWM_Callbacks.getStr(msk, 'Allocate_XCMP_CMPB');
            shadLvl   = EPWM_Callbacks.getStr(msk, 'Shadow_Level');
            viaAct    = xcmp && ~EPWM_Callbacks.isInputPort(msk, 'SpecifyXCMPActive');
            viaSh1    = xcmp && ~EPWM_Callbacks.isInputPort(msk, 'SpecifyXCMPShadow1');
            viaSh2    = xcmp && ~EPWM_Callbacks.isInputPort(msk, 'SpecifyXCMPShadow2');
            viaSh3    = xcmp && ~EPWM_Callbacks.isInputPort(msk, 'SpecifyXCMPShadow3');

            % Shadow level enables
            sh1en = xcmp && ~isequal(shadLvl, 'Shadow level zero');
            sh2en = sh1en && ~isequal(shadLvl, 'Shadow level one');
            sh3en = sh2en && ~isequal(shadLvl, 'Shadow level two');

            % CMPA allocation index (0-8)
            cmpAMap = {'Allocate 0 XCMP registers to CMPA',0, ...
                'Allocate XCMP1 register to CMPA',1, ...
                'Allocate XCMP1-XCMP2 registers to CMPA',2, ...
                'Allocate XCMP1-XCMP3 registers to CMPA',3, ...
                'Allocate XCMP1-XCMP4 registers to CMPA',4, ...
                'Allocate XCMP1-XCMP5 registers to CMPA',5, ...
                'Allocate XCMP1-XCMP6 registers to CMPA',6, ...
                'Allocate XCMP1-XCMP7 registers to CMPA',7, ...
                'Allocate XCMP1-XCMP8 registers to CMPA',8};
            cmpAIdx = 0;
            for ci = 1:2:length(cmpAMap)
                if isequal(cmpA, cmpAMap{ci}), cmpAIdx = cmpAMap{ci+1}; break; end
            end

            % CMPB allocation index (5-8)
            cmpBMap = {'Allocate XCMP5 register to CMPB',5, ...
                'Allocate XCMP5-XCMP6 registers to CMPB',6, ...
                'Allocate XCMP5-XCMP7 registers to CMPB',7, ...
                'Allocate XCMP5-XCMP8 registers to CMPB',8};
            cmpBIdx = 5;
            for ci = 1:2:length(cmpBMap)
                if isequal(cmpB, cmpBMap{ci}), cmpBIdx = cmpBMap{ci+1}; break; end
            end

            % Per-XCMP visibility: XCMP1..8
            % XCMP k Active visible when:
            %   - xcmp enabled
            %   - via dialog (not input port)
            %   - k is allocated:
            %     * k=1..4: cmpAIdx >= k
            %     * k=5..8: split AND (cmpAIdx>=k OR cmpBIdx>=k)
            for k = 1:8
                if k <= 4
                    allocated = xcmp && (cmpAIdx >= k);
                else
                    if split
                        allocated = xcmp && (cmpBIdx >= k);
                    else
                        allocated = xcmp && (cmpAIdx >= k);
                    end
                end

                % Active set
                sv(sprintf('XCMP%d_Active',         k), allocated && viaAct);
                sv(sprintf('XCMP%d_Active_Initial', k), allocated && ~viaAct && xcmp);
                if k <= 4
                    sv(sprintf('EPWMXA_tbctr_XCMP%d_active', k), allocated);
                else
                    sv(sprintf('EPWMXB_tbctr_XCMP%d_active', k), allocated);
                end

                % Shadow1 set
                sv(sprintf('XCMP%d_SHADOW1',         k), allocated && sh1en && viaSh1);
                sv(sprintf('XCMP%d_SHADOW1_Initial', k), allocated && sh1en && ~viaSh1 && xcmp);
                if k <= 4
                    sv(sprintf('EPWMXA_tbctr_XCMP%d_SHADOW1', k), allocated && sh1en);
                else
                    sv(sprintf('EPWMXB_tbctr_XCMP%d_SHADOW1', k), allocated && sh1en);
                end

                % Shadow2 set
                sv(sprintf('XCMP%d_SHADOW2',         k), allocated && sh2en && viaSh2);
                sv(sprintf('XCMP%d_SHADOW2_Initial', k), allocated && sh2en && ~viaSh2 && xcmp);
                if k <= 4
                    sv(sprintf('EPWMXA_tbctr_XCMP%d_SHADOW2', k), allocated && sh2en);
                else
                    sv(sprintf('EPWMXB_tbctr_XCMP%d_SHADOW2', k), allocated && sh2en);
                end

                % Shadow3 set
                sv(sprintf('XCMP%d_SHADOW3',         k), allocated && sh3en && viaSh3);
                sv(sprintf('XCMP%d_SHADOW3_Initial', k), allocated && sh3en && ~viaSh3 && xcmp);
                if k <= 4
                    sv(sprintf('EPWMXA_tbctr_XCMP%d_SHADOW3', k), allocated && sh3en);
                else
                    sv(sprintf('EPWMXB_tbctr_XCMP%d_SHADOW3', k), allocated && sh3en);
                end
            end

            % XMIN/XMAX/XTBPRD Active
            sv('XMIN_Active',   xcmp);
            sv('XMAX_Active',   xcmp);
            sv('XTBPRD_Active', xcmp);

            % XMIN/XMAX/XTBPRD Shadow sets
            sv('XMIN_Shadow1',   sh1en); sv('XMAX_Shadow1',   sh1en); sv('XTBPRD_Shadow1', sh1en);
            sv('XMIN_Shadow2',   sh2en); sv('XMAX_Shadow2',   sh2en); sv('XTBPRD_Shadow2', sh2en);
            sv('XMIN_Shadow3',   sh3en); sv('XMAX_Shadow3',   sh3en); sv('XTBPRD_Shadow3', sh3en);

            % Repeat count shadow buffers
            sv('Repeat_Count_Shadow_Buffer2', sh2en);
            sv('Repeat_Count_Shadow_Buffer3', sh3en);
        end

        function hideAllXCMPFields(msk)
            % Hide all XCMP value fields (called when XCMP mode is disabled).
            sv = @(n) EPWM_Callbacks.setVis(msk, n, false);
            for k = 1:8
                for sfx = {'Active','SHADOW1','SHADOW2','SHADOW3'}
                    sv(sprintf('XCMP%d_%s',         k, sfx{1}));
                    sv(sprintf('XCMP%d_%s_Initial', k, sfx{1}));
                    if k <= 4
                        sv(sprintf('EPWMXA_tbctr_XCMP%d_%s', k, lower(sfx{1})));
                        if ~strcmp(sfx{1},'Active')
                            sv(sprintf('EPWMXA_tbctr_XCMP%d_%s', k, sfx{1}));
                        end
                    else
                        sv(sprintf('EPWMXB_tbctr_XCMP%d_%s', k, lower(sfx{1})));
                        if ~strcmp(sfx{1},'Active')
                            sv(sprintf('EPWMXB_tbctr_XCMP%d_%s', k, sfx{1}));
                        end
                    end
                end
            end
            sv('XMIN_Active');  sv('XMAX_Active');  sv('XTBPRD_Active');
            sv('XMIN_Shadow1'); sv('XMAX_Shadow1'); sv('XTBPRD_Shadow1');
            sv('XMIN_Shadow2'); sv('XMAX_Shadow2'); sv('XTBPRD_Shadow2');
            sv('XMIN_Shadow3'); sv('XMAX_Shadow3'); sv('XTBPRD_Shadow3');
            sv('Repeat_Count_Shadow_Buffer2');
            sv('Repeat_Count_Shadow_Buffer3');
        end

        %% ================================================================
        %  VISIBILITY-ONLY VERSIONS (no MaskInit call - used internally)
        %% ================================================================

        function visOnly_SpecifyTimerPeriod(blk)
            msk = Simulink.Mask.get(blk);
            via_port = EPWM_Callbacks.isInputPort(msk, 'SpecifyTimerPeriod');
            EPWM_Callbacks.setVis(msk, 'Timer_Period',        ~via_port);
            EPWM_Callbacks.setVis(msk, 'Timer_Initial_Period', via_port);
        end

        function visOnly_SpecifyCMPVia(blk, cmp)
            % cmp = 'CMPA' | 'CMPB' | 'CMPC' | 'CMPD'
            msk = Simulink.Mask.get(blk);
            vp  = EPWM_Callbacks.isInputPort(msk, ['Specify' cmp 'Via']);
            EPWM_Callbacks.setVis(msk, [cmp 'Value'],         ~vp);
            EPWM_Callbacks.setVis(msk, [cmp '_Initial_Value'],  vp);
        end

        function visOnly_Enable_XCMP_Mode(blk)
            msk   = Simulink.Mask.get(blk);
            xcmp  = EPWM_Callbacks.isOn(msk, 'Enable_XCMP_Mode');
            split = xcmp && EPWM_Callbacks.isOn(msk, 'Enable_Split_XCMP');
            shadLvl = EPWM_Callbacks.getStr(msk, 'Shadow_Level');

            % Top-level XCMP controls - shown when XCMP mode is on
            EPWM_Callbacks.setVisMany(msk, ...
                {'Enable_Split_XCMP','Allocate_XCMP_CMPA', ...
                'SpecifyXCMPActive', ...
                'Load_Mode','Shadow_Level','Shadow_register_load_once', ...
                'ePWMLinkCMPA','ePWMLinkCMPB','ePWMLinkCMPC','ePWMLinkCMPD', ...
                'ePWMXAShadowLoadEvent','ePWMXBShadowLoadEvent'}, xcmp);

            % Allocate_XCMP_CMPB only when XCMP on AND split on
            EPWM_Callbacks.setVis(msk, 'Allocate_XCMP_CMPB', split);

            % SpecifyXCMPShadow1/2/3 visibility gated by Shadow_Level
            % Shadow1: hidden when shadow level zero
            sh1 = xcmp && ~isequal(shadLvl, 'Shadow level zero');
            % Shadow2: hidden when shadow level zero or one
            sh2 = sh1  && ~isequal(shadLvl, 'Shadow level one');
            % Shadow3: hidden when shadow level zero, one or two
            sh3 = sh2  && ~isequal(shadLvl, 'Shadow level two');
            EPWM_Callbacks.setVis(msk, 'SpecifyXCMPShadow1', sh1);
            EPWM_Callbacks.setVis(msk, 'SpecifyXCMPShadow2', sh2);
            EPWM_Callbacks.setVis(msk, 'SpecifyXCMPShadow3', sh3);

            if ~xcmp
                EPWM_Callbacks.hideAllXCMPFields(msk);
            else
                EPWM_Callbacks.visOnly_updateXCMPVisibility(blk);
            end
        end
    end
end

