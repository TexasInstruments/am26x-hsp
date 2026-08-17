function hLib = tmu_optimization
% TMU_OPTIMIZATION Code Replacement Library for AM263Px TMU
%
% Replaces standard math functions with TMU-accelerated implementations
% using ti_tmu_trig.h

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

hLib = RTW.TflTable;

rootDir = codertarget.arm_cortex_r.internal.getRootDir;
toolfileDir = fullfile(rootDir, 'toolchain', 'am263px', '+matlabshared', '+toolchain', '+ti_arm_clang');
load(fullfile(toolfileDir, 'tool_install_paths.mat'), "tool_install_path");
AM263PSDKPath = strrep(string(tool_install_path(4)), '\','/');  % index 4 is for AM263Px
TMUFilePath = fullfile(AM263PSDKPath, 'source', 'mathlib', 'trig', 'ti_tmu_trig.h');
[filepath, ~, ~] = fileparts(TMUFilePath);

%---------- entry: log2 -----------
hEnt = RTW.TflCFunctionEntry;
hEnt.setTflCFunctionEntryParameters( ...
    'Key', 'log2', ...
    'Priority', 100, ...
    'ImplementationName', 'ti_tmu_log_pu', ...
    'ImplementationHeaderFile', 'ti_tmu_trig.h', ...
    'ImplementationHeaderPath', filepath);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
arg.IOType = 'RTW_IO_INPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.Implementation.setReturn(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
hEnt.Implementation.addArgument(arg);

hLib.addEntry(hEnt);

%---------- entry: atan -----------
hEnt = RTW.TflCFunctionEntry;
hEnt.setTflCFunctionEntryParameters( ...
    'Key', 'atan', ...
    'Priority', 100, ...
    'ImplementationName', 'ti_tmu_atan', ...
    'ImplementationHeaderFile', 'ti_tmu_trig.h', ...
    'ImplementationHeaderPath', filepath);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
arg.IOType = 'RTW_IO_INPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.Implementation.setReturn(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
hEnt.Implementation.addArgument(arg);

hLib.addEntry(hEnt);

%---------- entry: atan2 -----------
hEnt = RTW.TflCFunctionEntry;
hEnt.setTflCFunctionEntryParameters( ...
    'Key', 'atan2', ...
    'Priority', 100, ...
    'ImplementationName', 'ti_tmu_atan2', ...
    'ImplementationHeaderFile', 'ti_tmu_trig.h', ...
    'ImplementationHeaderPath', filepath);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
arg.IOType = 'RTW_IO_INPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('u2', 'single');
arg.IOType = 'RTW_IO_INPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.Implementation.setReturn(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
hEnt.Implementation.addArgument(arg);

arg = hEnt.getTflArgFromString('u2', 'single');
hEnt.Implementation.addArgument(arg);

hLib.addEntry(hEnt);

%---------- entry: cos -----------
hEnt = RTW.TflCFunctionEntry;
hEnt.setTflCFunctionEntryParameters( ...
    'Key', 'cos', ...
    'Priority', 100, ...
    'ImplementationName', 'ti_tmu_cos', ...
    'ImplementationHeaderFile', 'ti_tmu_trig.h', ...
    'ImplementationHeaderPath', filepath);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
arg.IOType = 'RTW_IO_INPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.Implementation.setReturn(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
hEnt.Implementation.addArgument(arg);

hLib.addEntry(hEnt);

%---------- entry: exp -----------
hEnt = RTW.TflCFunctionEntry;
hEnt.setTflCFunctionEntryParameters( ...
    'Key', 'exp', ...
    'Priority', 100, ...
    'ImplementationName', 'ti_tmu_iexp_pu', ...
    'ImplementationHeaderFile', 'ti_tmu_trig.h', ...
    'ImplementationHeaderPath', filepath);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
arg.IOType = 'RTW_IO_INPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.Implementation.setReturn(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
hEnt.Implementation.addArgument(arg);

hLib.addEntry(hEnt);

%---------- entry: pow -----------
hEnt = RTW.TflCFunctionEntry;
hEnt.setTflCFunctionEntryParameters( ...
    'Key', 'pow', ...
    'Priority', 100, ...
    'ImplementationName', 'ti_tmu_powf', ...
    'ImplementationHeaderFile', 'ti_tmu_trig.h', ...
    'ImplementationHeaderPath', filepath);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
arg.IOType = 'RTW_IO_INPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('u2', 'single');
arg.IOType = 'RTW_IO_INPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.Implementation.setReturn(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
hEnt.Implementation.addArgument(arg);

arg = hEnt.getTflArgFromString('u2', 'single');
hEnt.Implementation.addArgument(arg);

hLib.addEntry(hEnt);

%---------- entry: sin -----------
hEnt = RTW.TflCFunctionEntry;
hEnt.setTflCFunctionEntryParameters( ...
    'Key', 'sin', ...
    'Priority', 100, ...
    'ImplementationName', 'ti_tmu_sin', ...
    'ImplementationHeaderFile', 'ti_tmu_trig.h', ...
    'ImplementationHeaderPath', filepath);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
arg.IOType = 'RTW_IO_INPUT';
hEnt.addConceptualArg(arg);

arg = hEnt.getTflArgFromString('y1', 'single');
arg.IOType = 'RTW_IO_OUTPUT';
hEnt.Implementation.setReturn(arg);

arg = hEnt.getTflArgFromString('u1', 'single');
hEnt.Implementation.addArgument(arg);

hLib.addEntry(hEnt);

end