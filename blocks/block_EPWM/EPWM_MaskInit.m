function EPWM_MaskInit(block)
% EPWM_MaskInit  Parameter encoding and port switching for the EPWM block.
%
% ARCHITECTURE OVERVIEW
% =====================
% The EPWM block uses a two-layer architecture to achieve fast model
% loading while supporting 500+ configuration parameters:
%
%   [Outer Mask - EPWM subsystem]
%       - Standard Simulink mask with all user-visible parameters
%       - Loads instantly - no System Object overhead at model open
%       - Parameter callbacks are defined in EPWM_Callbacks.m
%       - Visibility logic in callbacks mirrors the reference System Object
%         (EPWM_Callbacks.m isInactivePropertyImpl) exactly
%
%   [This file - EPWM_MaskInit.m]
%       - Called ONLY when the user clicks Apply/OK in the mask dialog,
%         or when a parameter callback triggers it (port count changes)
%       - NOT called on model open or library load
%       - Reads all outer mask parameters via get_param()
%       - Converts string dropdown values to integer enum codes
%       - Packs all encoded values into a single comma-separated string
%       - Writes that string into the inner EPWM_Core block's
%         'EncodedParams' property via a single set_param() call
%       - Switches optional input ports (TimerPeriod, CMPA..D, XCMP*)
%         between Ground and Inport blocks based on 'Specify via' settings
%
%   [Inner Block - EPWM_Core (MATLAB System block)]
%       - Contains EPWM_Core System Object
%       - Has exactly ONE tuneable property: EncodedParams (string)
%       - On code generation, EPWM_Core.setupImpl() unpacks
%         EncodedParams back into individual values and calls the C driver
%         setup functions (epwm_timebase_setup, epwm_xcmp_setup, etc.)
%         via coder.ceval() with MW_EPWM.h structs
%
%   [EPWM_Callbacks.m]
%       - Static class with one method per mask parameter that needs
%         a callback (dropdowns that affect visibility or port count)
%       - Visibility-only callbacks: update mask parameter visibility
%         directly without calling MaskInit (no port changes)
%       - Port-affecting callbacks: update visibility THEN call MaskInit
%         so port blocks are switched and EncodedParams is repacked
%       - initAllVisibility(): one-time utility to set correct initial
%         visibility on a freshly placed block - NOT called from MaskInit
%
% ADDING NEW PARAMETERS
% =====================
%   1. Add parameter to the outer mask in the library
%   2. Add read line in the appropriate section below (ps/pn/pb)
%   3. Add enum conversion in the helper converters section
%   4. Add encoded value to the vals[] array in the correct position
%   5. Update EPWM_Core.m unpackParams() to match the new position
%   6. Add visibility callback to EPWM_Callbacks.m if needed
%   7. Register callback in EPWM_SetCallbacks.m and re-run it
%
% See also: EPWM_Core, EPWM_Callbacks, EPWM_SetCallbacks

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

innerBlock = [block '/EPWM_Core'];

%% ---- Derive device from parent library name ----
% Library name convention: peripheral_library_blocks_<device>
% e.g. peripheral_library_blocks_am261x -> 'AM261X'
libName = bdroot(block);
toks    = regexp(libName, 'peripheral_library_blocks_(\w+)', 'tokens', 'once');
if ~isempty(toks)
    device = upper(toks{1});   % 'AM261X', 'AM263X', 'AM263PX'
else
    device = 'AM261X';         % safe fallback
end

%% ---- Read ALL mask parameters via get_param ----
% This is required because MaskInit is called as an external function.
% Mask parameter variables are NOT automatically in scope here.
p = get_param(block, 'MaskValues');
n = get_param(block, 'MaskNames');
% Build a struct for easy access by name
mp = struct();
for k = 1:numel(n)
    mp.(n{k}) = p{k};
end

%% ---- Encode all parameters via shared encoder ----
% EPWM_EncodeParams reads mp, converts all enums, assembles vals[]
% and returns a comma-separated string. Device name controls which
% feature groups are included (MDL+ICL+GlobalLoad for AM261X/AM263PX only, skipped silently on AM263X).
encoded = EPWM_EncodeParams(mp, device);

%% ---- Read port-switching flags directly from mp ----
SpecifyTimerPeriod_v = strcmp(mp.SpecifyTimerPeriod, 'Input Port');
SpecifyCMPAVia_v     = strcmp(mp.SpecifyCMPAVia,     'Input Port');
SpecifyCMPBVia_v     = strcmp(mp.SpecifyCMPBVia,     'Input Port');
SpecifyCMPCVia_v     = strcmp(mp.SpecifyCMPCVia,     'Input Port');
SpecifyCMPDVia_v     = strcmp(mp.SpecifyCMPDVia,     'Input Port');
SpecifyXCMPActive_v  = strcmp(mp.SpecifyXCMPActive,  'Specify via Input Port');
SpecifyXCMPShadow1_v = strcmp(mp.SpecifyXCMPShadow1, 'Specify via Input Port');
SpecifyXCMPShadow2_v = strcmp(mp.SpecifyXCMPShadow2, 'Specify via Input Port');
SpecifyXCMPShadow3_v = strcmp(mp.SpecifyXCMPShadow3, 'Specify via Input Port');


% Push into inner MATLAB System block
set_param(innerBlock, 'EncodedParams', encoded);
% Push Specify* flags so stepImpl strcmp checks work correctly at codegen
set_param(innerBlock, 'SpecifyTimerPeriod',  mp.SpecifyTimerPeriod);
set_param(innerBlock, 'SpecifyCMPAVia',      mp.SpecifyCMPAVia);
set_param(innerBlock, 'SpecifyCMPBVia',      mp.SpecifyCMPBVia);
set_param(innerBlock, 'SpecifyCMPCVia',      mp.SpecifyCMPCVia);
set_param(innerBlock, 'SpecifyCMPDVia',      mp.SpecifyCMPDVia);
set_param(innerBlock, 'SpecifyXCMPActive',   mp.SpecifyXCMPActive);
set_param(innerBlock, 'SpecifyXCMPShadow1',  mp.SpecifyXCMPShadow1);
set_param(innerBlock, 'SpecifyXCMPShadow2',  mp.SpecifyXCMPShadow2);
set_param(innerBlock, 'SpecifyXCMPShadow3',  mp.SpecifyXCMPShadow3);

%% ---- Switch Ground<->Inport for each optional input port ----
% Called from MaskInitFcn context which is the correct place for
% replace_block on MaskSelfModifiable library-linked blocks.
% Assign sequential port numbers based on how many are actually enabled.
% Using fixed absolute numbers causes ghost ports when there are gaps
% (e.g. if only XCMPActive is on, assigning port=6 creates dummy ports 1-5).
% Ground blocks are not ports - only Inports count toward port numbering.
portIdx = 0;
portIdx = switch_port(block, 'TimerPeriod', SpecifyTimerPeriod_v,  portIdx);
portIdx = switch_port(block, 'CMPA',        SpecifyCMPAVia_v,       portIdx);
portIdx = switch_port(block, 'CMPB',        SpecifyCMPBVia_v,       portIdx);
portIdx = switch_port(block, 'CMPC',        SpecifyCMPCVia_v,       portIdx);
portIdx = switch_port(block, 'CMPD',        SpecifyCMPDVia_v,       portIdx);
portIdx = switch_port(block, 'XCMPActive',  SpecifyXCMPActive_v,    portIdx);
portIdx = switch_port(block, 'XCMPShadow1', SpecifyXCMPShadow1_v,  portIdx);
portIdx = switch_port(block, 'XCMPShadow2', SpecifyXCMPShadow2_v,  portIdx);
portIdx = switch_port(block, 'XCMPShadow3', SpecifyXCMPShadow3_v,  portIdx); %#ok<NASGU>
end
% =========================================================================
% TODO: Properties declared in EPWM_Callbacks.m that are NOT currently passed
% to any C struct in setupImpl (MW_EPWM.h has no matching field).
% These may need to be added to the C struct or confirmed as UI-only.
%
% --- Time Base ---
%   Force_Sync_Pulse
%
% --- Action Qualifier (event ENABLE checkboxes - action enums ARE passed) ---
%   ePWMXA_TBCTR_Zero, ePWMXA_TBCTR_Period
%   ePWMXA_TBCTR_Up_CMPA, ePWMXA_TBCTR_Down_CMPA
%   ePWMXA_TBCTR_Up_CMPB, ePWMXA_TBCTR_Down_CMPB
%   ePWMXA_T1_Event_Count_Up, ePWMXA_T1_Event_Count_Down
%   ePWMXA_T2_Event_Count_Up, ePWMXA_T2_Event_Count_Down
%   ePWMXB_TBCTR_Zero, ePWMXB_TBCTR_Period
%   ePWMXB_TBCTR_Up_CMPA, ePWMXB_TBCTR_Down_CMPA
%   ePWMXB_TBCTR_Up_CMPB, ePWMXB_TBCTR_Down_CMPB
%   ePWMXB_T1_Event_Count_Up, ePWMXB_T1_Event_Count_Down
%   ePWMXB_T2_Event_Count_Up, ePWMXB_T2_Event_Count_Down
%
% --- Digital Compare ---
%   DCCounterCaptureEnableEvent
%   ADC_SOC_Generate_DCAEVT1, SYNCOUT_Generate_DCAEVT1
%   ADC_SOC_Generate_DCBEVT1, SYNCOUT_Generate_DCBEVT1
%
% --- Event Trigger ---
%   Force_Interrupt_Event_Count_Value
%
% --- Counter Compare ---
%   Enable_Global_Load_CMPA, GlobalLoadRegisterCMPA
%   Enable_Global_Load_CMPB, GlobalLoadRegisterCMPB
%   Enable_Global_Load_CMPC, GlobalLoadRegisterCMPC
%   Enable_Global_Load_CMPD, GlobalLoadRegisterCMPD
% =========================================================================

function portIdx = switch_port(outerPath, blkName, enablePort, portIdx)
% switch_port  Toggle a named block between Inport and Ground.
%   outerPath  - path to the EPWM_W1 subsystem (= block in MaskInit)
%   blkName    - name of the Ground/Inport block inside (e.g. 'CMPA')
%   enablePort - true = switch to Inport, false = switch to Ground
%   portIdx    - running port counter (incremented only when enabled)
%                prevents ghost ports from fixed absolute port numbers
%
%   Returns updated portIdx for the next call.
%
%   Must be called from MaskInitFcn context (not from callbacks).
%   replace_block only works on MaskSelfModifiable library-linked blocks
%   when called from the InitFcn context.
blkPath = [outerPath '/' blkName];
try
    currentType = get_param(blkPath, 'BlockType');
catch
    return; % block does not exist - skip silently
end
if enablePort
    if strcmp(currentType, 'Ground')
        replace_block(blkPath, currentType, 'Inport', 'noprompt');
    end
    portIdx = portIdx + 1;
    set_param(blkPath, 'Port', num2str(portIdx));
else
    if strcmp(currentType, 'Inport')
        replace_block(blkPath, currentType, 'Ground', 'noprompt');
    end
end
end

