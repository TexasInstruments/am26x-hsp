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
rootDir = codertarget.arm_cortex_r.internal.getRootDir;
toolchainDir = fullfile(rootDir,'toolchain','am261x','+matlabshared','+toolchain','+ti_arm_clang');
load(fullfile(toolchainDir, 'tool_install_paths.mat'), "tool_install_path");

ccsPath = strrep(string(tool_install_path(1)), '\','/');
ccsARMPath = strrep(string(tool_install_path(2)), '\','/');
sdkPath = strrep(string(tool_install_path(5)), '\','/');
linkerPath = toolchainDir;
ccsPath = convertStringsToChars(ccsPath);
ccsARMPath = convertStringsToChars(ccsARMPath);
sdkPath = convertStringsToChars(sdkPath);


setenv('MCUSDKINSTALLDIR',sdkPath);
setenv('CCSARMINSTALLDIR',ccsARMPath);
setenv('CCSROOT',ccsPath);
setenv('LINKERCMDDIR',linkerPath);

MCUSDKINSTALLDIR = getenv('MCUSDKINSTALLDIR');
CCSARMINSTALLDIR = getenv('CCSARMINSTALLDIR');
CCSROOT = getenv('CCSROOT');
LINKERCMDDIR = getenv('LINKERCMDDIR');

setenvFile = fullfile(pwd, 'mwsetenv.bat');
fd = fopen(setenvFile,'w+');
fprintf(fd, 'setx CCSARMINSTALLDIR "%s"\n', CCSARMINSTALLDIR);
fprintf(fd, 'setx CCSROOT "%s"\n', CCSROOT);
fprintf(fd, 'setx MCUSDKINSTALLDIR "%s"\n', MCUSDKINSTALLDIR);
fprintf(fd, 'setx LINKERCMDDIR "%s"\n', LINKERCMDDIR);
fprintf(fd, 'setx TI_TOOLS "%s"\n', fullfile(CCSARMINSTALLDIR,'bin'));
fprintf(fd, 'setx TI_INCLUDE "%s"\n', fullfile(CCSARMINSTALLDIR,'include'));
fprintf(fd, 'setx TI_LIB "%s"\n', fullfile(CCSARMINSTALLDIR,'lib'));
fprintf(fd, 'setx TI_NORTOS "%s"\n', fullfile(MCUSDKINSTALLDIR,'source','kernel','nortos','lib'));
fprintf(fd, 'setx TI_DRIVERS "%s"\n', fullfile(MCUSDKINSTALLDIR,'source','drivers','lib'));
fprintf(fd, 'setx TI_BOARD "%s"\n', fullfile(MCUSDKINSTALLDIR,'source','board','lib'));
fprintf(fd, 'setx SFO_LIB "%s"\n', fullfile(MCUSDKINSTALLDIR,'source','calibration','lib'));
fprintf(fd, 'setx MCUSDK_INCLUDE "%s"\n', fullfile(MCUSDKINSTALLDIR,'source'));
fprintf(fd, 'setx LINKER_CMD_DIR "%s"\n', LINKERCMDDIR);
fclose(fd);
system(setenvFile);