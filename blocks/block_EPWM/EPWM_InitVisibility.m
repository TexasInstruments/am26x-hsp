function EPWM_InitVisibility(lib_name, blk_name, callbacks_class)
% EPWM_InitVisibility  Run all visibility callbacks once on an EPWM block
% to set the correct initial visibility state of all mask parameters.
%
% USAGE
% -----
%   % AM261X
%   EPWM_InitVisibility('peripheral_library_blocks_am261x', 'EPWM')
%
%   % AM263X
%   EPWM_InitVisibility('peripheral_library_blocks_am263x', 'EPWM')
%
%   % AM263PX
%   EPWM_InitVisibility('peripheral_library_blocks_am263px', 'EPWM')
%
% WHEN TO RUN
% -----------
% Run this script ONCE after:
%   - Copying a block from one device to another
%   - After EPWM_SetCallbacks has been run
%   - Any time the default visibility state of the block looks wrong
%
% HOW IT WORKS
% ------------
% Calls every visibility callback method in the Callbacks class on the
% block. The order matters - parent callbacks are called before children
% so cascaded visibility (e.g. Enable_EPWM_Interrupt before
% InterruptEventSources) is set correctly.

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


if nargin < 1, lib_name        = 'peripheral_library_blocks_am261x'; end
if nargin < 2, blk_name        = 'EPWM'; end
if nargin < 3, callbacks_class = 'EPWM_Callbacks'; end

blk_path = [lib_name '/' blk_name];

% Load library if not already loaded
if ~bdIsLoaded(lib_name)
    load_system(lib_name);
end
set_param(lib_name, 'Lock', 'off');

fprintf('\n=== EPWM_InitVisibility ===\n');
fprintf('Library        : %s\n', lib_name);
fprintf('Block          : %s\n', blk_path);
fprintf('Callbacks class: %s\n\n', callbacks_class);

% Call a static method by name on the callbacks class.
% Uses dot notation: 'ClassName.MethodName'
% Silently skips if method does not exist (device-specific methods).
    function callCbk(method_name)
        try
            feval([callbacks_class '.' method_name], blk_path);
            fprintf('  [OK] %s\n', method_name);
        catch ME
            fprintf('  [--] %s  (%s)\n', method_name, ME.message);
        end
    end

% ---- Time Base ----
callCbk('SpecifyTimerPeriod');
callCbk('Phase_Shift_Load_Enable');

% ---- Counter Compare ----
callCbk('SpecifyCMPAVia');
callCbk('SpecifyCMPBVia');
callCbk('SpecifyCMPCVia');
callCbk('SpecifyCMPDVia');
callCbk('Enable_LinkCounterCMPA');
callCbk('Enable_LinkCounterCMPB');
callCbk('Enable_LinkCounterCMPC');
callCbk('Enable_LinkCounterCMPD');
callCbk('Enable_Shadow_Load_CMPA');
callCbk('Enable_Shadow_Load_CMPB');
callCbk('Enable_Shadow_Load_CMPC');
callCbk('Enable_Shadow_Load_CMPD');

% ---- Action Qualifier ----
callCbk('Enable_ePWMXA_Shadow_Mode');
callCbk('Enable_ePWMXB_Shadow_Mode');

% ---- Chopper ----
callCbk('Use_Chopper');

% ---- Trip Zone ----
callCbk('Use_Advanced_EPWM_Trip_Zone_Actions');

% ---- Dead Band ----
callCbk('Enable_Rising_Edge_Delay');
callCbk('Enable_Falling_Edge_Delay');
callCbk('Enable_Deadband_Control_Global_Load');
callCbk('EnableDeadbandControlShadowMode');
callCbk('Enable_RED_Global_Load');
callCbk('Enable_RED_Shadow_Mode');
callCbk('Enable_FED_Global_Load');
callCbk('Enable_FED_Shadow_Mode');

% ---- Event Trigger ----
% Children first, then parents
callCbk('InterruptEventSources');               % hides mixed event fields
callCbk('Enable_Interrupt_Event_Count_Initial_Value'); % hides count init field
callCbk('SOCATriggerSource');                   % hides SOCA mixed fields
callCbk('SOCA_Trigger_Event_Count_Init_Enable'); % hides SOCA count init
callCbk('SOCBTriggerSource');                   % hides SOCB mixed fields
callCbk('SOCB_Trigger_Event_Count_Init_Enable'); % hides SOCB count init
% Parents after children
callCbk('Enable_EPWM_Interrupt');   % -> InterruptEventSources, CountInit
callCbk('SOCA_Trigger_Enable');     % -> SOCATriggerSource, CountInit
callCbk('SOCB_Trigger_Enable');     % -> SOCBTriggerSource, CountInit

% ---- HRPWM ----
% Children first, then parent
callCbk('HRPWM_High_Resolution_Period_Enable'); % hides HR period value
callCbk('Enable_Automatic_HRMSTEP_Scaling');   % hides SFO, MEP_Scale
callCbk('HRPWMChannelAEdgeMode');              % hides HR CMPA fields
callCbk('HRPWMChannelBEdgeMode');              % hides HR CMPB fields
callCbk('HRPWMDeadbandEdgeMode');              % hides RED/FED HR fields
% Parent after children - cascades to all HRPWM sub-fields
callCbk('Enable_HRPWM_Support');

% ---- Diode Emulation ----
% Child first, then parent
callCbk('Enable_Trip_Monitor_Mode'); % hides monitor threshold/step fields
callCbk('Enable_DE_Mode');           % -> Enable_Trip_Monitor_Mode

% ---- MDL (AM263PX / AM261X only - skipped silently on AM263X) ----
callCbk('Enable_MDLA');
callCbk('Enable_MDLB');

% ---- ICL (AM263PX / AM261X only - skipped silently on AM263X) ----
callCbk('Enable_ICL_BlockA');
callCbk('Enable_ICL_BlockB');

% ---- Global Load (AM263PX / AM261X only - skipped silently on AM263X) ----
% Child first, then parent
callCbk('Enable_OneShot_Mode');               % hides reload/force fields
callCbk('Enable_Global_Shadow_Active_Load');  % -> Enable_OneShot_Mode

% ---- Digital Compare ----
% Explicitly hide DC CombTrip params - not covered by any callback
% These are only visible when TripInput = 'Combinational' which is non-default
msk = Simulink.Mask.get(blk_path);
dcCombNames = cell(1, 60);
idx = 1;
for k = 1:15
    dcCombNames{idx}   = sprintf('DCAHigh_CombTrip%d_Input', k);
    dcCombNames{idx+1} = sprintf('DCALow_CombTrip%d_Input',  k);
    dcCombNames{idx+2} = sprintf('DCBHigh_CombTrip%d_Input', k);
    dcCombNames{idx+3} = sprintf('DCBLow_CombTrip%d_Input',  k);
    idx = idx + 4;
end
for k = 1:numel(dcCombNames)
    p = msk.getParameter(dcCombNames{k});
    if ~isempty(p), p.Visible = 'off'; end
end
fprintf('  [OK] DC CombTrip params hidden (%d params)\n', numel(dcCombNames));

% Explicitly hide XCMP AQ params for XCMP5-8 on XA side
% (these are shown only when split=off AND cmpAIdx>=5, which is non-default)
for k = 5:8
    for sfx = {'active','SHADOW1','SHADOW2','SHADOW3'}
        p = msk.getParameter(sprintf('EPWMXA_tbctr_XCMP%d_%s', k, sfx{1}));
        if ~isempty(p), p.Visible = 'off'; end
    end
end
fprintf('  [OK] XCMP XA XCMP5-8 AQ params hidden\n');

% Children first, then parents
callCbk('DCAHigh');                     % hides DCAHigh CombTrip1-15 (default Trip 1 -> hidden)
callCbk('DCALow');                      % hides DCALow CombTrip1-15
callCbk('DCBHigh');                     % hides DCBHigh CombTrip1-15
callCbk('DCBLow');                      % hides DCBLow CombTrip1-15
callCbk('BlankingWindowStartEvent');    % hides mixed event fields
callCbk('Enable_Edge_Filter_Valley_Capture'); % hides valley fields
callCbk('Select_Delayed_Output_of_Edge_Filter'); % hides delay fields
callCbk('Capture_Input');              % hides combinational input trips
callCbk('Capture_gate');               % hides combinational gate trips
% Parents after children
callCbk('Blanking_Window_Usage');       % -> BlankingWindowStartEvent
callCbk('Enable_DC_Counter_Capture');
callCbk('Use_Edge_Filter');             % -> valley capture, delayed output
callCbk('Use_Event_Detection');

% ---- XCMP ----
% Children first (hide sub-fields), then parent drives final state
callCbk('Enable_Split_XCMP');       % hides Allocate_XCMP_CMPB when split off
callCbk('SpecifyXCMPActive');       % hides/shows active dialog fields
callCbk('SpecifyXCMPShadow1');      % hides/shows shadow1 dialog fields
callCbk('SpecifyXCMPShadow2');      % hides/shows shadow2 dialog fields
callCbk('SpecifyXCMPShadow3');      % hides/shows shadow3 dialog fields
callCbk('Allocate_XCMP_CMPA');      % hides/shows per-register XCMP1-8
callCbk('Allocate_XCMP_CMPB');      % hides/shows per-register XCMP5-8
callCbk('Shadow_Level');            % hides/shows shadow set visibility
% Enable_XCMP_Mode last - master drives all XCMP visibility
callCbk('Enable_XCMP_Mode');

% Save library
save_system(lib_name);
fprintf('\nVisibility initialized and library saved.\n\n');
end