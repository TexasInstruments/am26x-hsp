function onAfterCodegenHookAM263Px(hCS,buildInfo)
%ONAFTERCODEGENHOOK_BOSE Creates an archive of Embeded Coder Generated Files
%This function generates an archive of all the Simulink generated files
%This file generates a bat file to create a library of Simulink generated C
%files. The Makefiles link command will be replaced by a call to the bat
%file gnerated here.

%
%  Copyright (C) 2026 Texas Instruments Incorporated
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

coreSelected = codertarget.data.getParameterValue(hCS, 'CpuInfo.CoreSelection');
OS = codertarget.data.getParameterValue(hCS, 'RTOS');

% Detect toolchain/OS mismatch before updateToolchain silently overwrites it.
% A user who edits the Toolchain directly (without changing the OS setting)
% will see a silent reset at build time — catch it here instead.
currentToolchain = get_param(hCS, 'Toolchain');
toolchainIsFreeRTOS = contains(currentToolchain, 'FreeRTOS');
osIsFreeRTOS = strcmp(OS, 'FreeRTOS');
if toolchainIsFreeRTOS ~= osIsFreeRTOS
    error('am263x:toolchainOSMismatch', ...
        ['Toolchain/OS mismatch detected.\n' ...
         '  Toolchain   : %s\n' ...
         '  OS Setting  : %s\n\n' ...
         'Do NOT change the Toolchain directly.\n' ...
         'To switch between Baremetal and FreeRTOS, go to:\n' ...
         '  Hardware Settings -> Hardware Implementation ->\n' ...
         '  Hardware Board Settings -> Operating System/Scheduler\n' ...
         'and select the desired OS from the "Operating System" dropdown.\n\n' ...
         'NOTE: After this error the Toolchain dropdown may visually appear\n' ...
         'to match the OS setting, but the disconnect is still present internally.\n' ...
         'If you build again without fixing it, the mismatch will reappear.\n' ...
         'To clear it: switch the Toolchain to any other entry, then reselect\n' ...
         'the correct one — that forces the setting to re-sync.'], ...
        currentToolchain, OS);
end

if(strcmp(coreSelected, 'Core0') && strcmp(OS, 'Baremetal'))
    linkerCmdFile = '$(LINKER_CMD_DIR)/linker.cmd';
elseif(strcmp(coreSelected, 'Core0') && strcmp(OS, 'FreeRTOS'))
    linkerCmdFile = '$(LINKER_CMD_DIR)/linkerfreertos.cmd';
elseif(strcmp(coreSelected, 'Core1'))
    linkerCmdFile = '$(LINKER_CMD_DIR)/linker_core1.cmd';
elseif(strcmp(coreSelected, 'Core2'))
    linkerCmdFile = '$(LINKER_CMD_DIR)/linker_core2.cmd';
elseif(strcmp(coreSelected, 'Core3'))
    linkerCmdFile = '$(LINKER_CMD_DIR)/linker_core3.cmd';
end

buildInfo.addLinkFlags(['-Wl,-l',linkerCmdFile]);
% Clock macro only used in ert_main.c and its dummy. Place it before CCSProject spec
clock = getpref('AM26xPref', 'Clock');
clockMhz = regexprep(clock, '000000', '');
addDefines(buildInfo, ['-DMCLK_FREQ_HZ=' clockMhz], 'SkipForSil');
% Add defines for baudrate for PIL and External Mode
baudRate = getpref('AM26xPref', 'Baud');
addDefines(buildInfo,  ['-DAM26x_BAUDRATE=' baudRate], 'SkipForSil');

% CCS project creation
% Create CCS project only for normal target builds with TI ARM Clang toolchain.
% Skip for:
%   PIL      : xil_info.IsPil  (MathWorks build-framework flag)
%   SIL      : xil_info.IsSil  (MathWorks build-framework flag)
%   Model-ref: isRefModel - slprj/ert sub-builds carry host-side MATLAB
%              include paths and are not standalone target executables
%   Ext Mode : XCP serial transport, no standalone CCS project needed
%   IAR      : uses IAR Embedded Workbench, not CCS
modelName  = get_param(getModel(hCS), 'Name');
h          = coder.internal.ModelCodegenMgr.getInstance(getModel(hCS));
xil_info   = h.MdlRefBuildArgs.XilInfo;
isRefModel = ~strcmpi(get_param(modelName, 'ModelReferenceTargetType'), 'NONE');
simMode        = get_param(modelName, 'SimulationMode');
isExternalMode = strcmpi(simMode, 'external');
skipCCSProject = xil_info.IsPil || xil_info.IsSil || isRefModel || isExternalMode;

% CCS Project creation starts here
if ~skipCCSProject
    am263x.createCCSprojectAM263Px(hCS,buildInfo);
end

end


