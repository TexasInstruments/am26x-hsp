function loadAndRun(~,executableFile,~,varargin)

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

fprintf('Launcher command /n');


this_file_dir = mfilename('fullpath');
[this_dir, ~] = fileparts(this_file_dir);

[path, name, ~] = fileparts(executableFile);
copyfile(executableFile,fullfile(path,[name '.elf']));

setupFile_Dir = strrep(this_dir, '+matlabshared\+target\+am26x\+am261x', 'toolchain\am261x\+matlabshared\+toolchain\+ti_arm_clang');

load(fullfile(setupFile_Dir, 'tool_install_paths.mat'), "tool_install_path");

ccsPath = strrep(string(tool_install_path(1)), '\','/');

ccsPath = convertStringsToChars(ccsPath);

thisFilePath = fileparts(mfilename('fullpath') );
thisFilePath = replace (thisFilePath , '\', '/');

ccxmlPath = [thisFilePath '/AM261x.ccxml'];
executableFile = replace (executableFile , '\', '/');
binaryPath = executableFile;
disp(executableFile);
dsspath = [ccsPath '/ccs/ccs_base/scripting/bin/'];
hCS=getActiveConfigSet(bdroot);
coreSelected = codertarget.data.getParameterValue(hCS, 'CpuInfo.CoreSelection');

LoadJSpath = [thisFilePath '/openSession.js'];

dssBatFile = [dsspath 'dss.bat'];

if(strcmp(coreSelected,'Core0'))
    commandStr = [dssBatFile ' ' LoadJSpath ' ' ccxmlPath ' ' binaryPath ' ' '".*Cortex_R5_0*"'];
elseif(strcmp(coreSelected,'Core1'))
    commandStr = [dssBatFile ' ' LoadJSpath ' ' ccxmlPath ' ' binaryPath ' ' '".*Cortex_R5_1*"'];
end

system(commandStr);


end
