function hsp_am26x_remove

% Function to remove AM26x Target, peripheral device driver blocks and
% toolchain

%  Copyright (C) 2023-2026 Texas Instruments Incorporated.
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

% Get path of this file (same as target path)
tmp_Fullpath = mfilename('fullpath');
[tgtDir, ~] = fileparts(tmp_Fullpath);

% Remove from MATLAB path using helper function
removeHSPPaths(tgtDir);

rmpref('AM26xPref');
sl_refresh_customizations;
RTW.TargetRegistry.reset;
savepath;
end

%% Helper function to remove HSP paths from MATLAB environment
function removeHSPPaths(tgtDir)

rmpath(tgtDir);
rmpath(fullfile(tgtDir, 'registry'));
rmpath(fullfile(tgtDir, 'src'));
rmpath(genpath(fullfile(tgtDir, 'blocks')));
rmpath(genpath(fullfile(tgtDir, 'examples')));
rmpath(genpath(fullfile(tgtDir, 'toolchain')));
rmpath(genpath(fullfile(tgtDir, 'doc')));
rmpath(fullfile(tgtDir, 'code_replacement'));
rmpath(fullfile(tgtDir, 'sl_cus'));
disp('Removed AM26x HSP and device driver blocks!');

end
