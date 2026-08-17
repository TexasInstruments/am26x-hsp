function hsp_am26x_setup

% Function to install AM26x Target, peripheral device driver blocks and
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

% Load default paths from configuration file (create if doesn't exist)
try
    config = am263x.setup.getConfig();
    useDefaults = false;
    fprintf('Loaded default paths from configuration file\n');
catch
    useDefaults = true;
    fprintf('INFO: hsp_am26x_config.json file that stores recently used paths not found.\n');
end

% Set default values for each path with priority:
% 1. Config file (if exists and not empty)
% 2. Hardcoded fallback paths

if useDefaults || isempty(config.ccs_install_path) || config.ccs_install_path == ""
    defaultCCS = 'C:\ti\ccs2050';
else
    defaultCCS = config.ccs_install_path;
end

if useDefaults || isempty(config.ti_arm_clang_path) || config.ti_arm_clang_path == ""
    defaultClang = 'C:\ti\ccs2050\ccs\tools\compiler\ti-cgt-armllvm_4.0.4.LTS';
else
    defaultClang = config.ti_arm_clang_path;
end

if useDefaults || isempty(config.am263x_sdk_path) || config.am263x_sdk_path == ""
    defaultAM263xSDK = 'C:\ti\mcu_plus_sdk_am263x_26_00_00_06';
else
    defaultAM263xSDK = config.am263x_sdk_path;
end

if useDefaults || isempty(config.am263px_sdk_path) || config.am263px_sdk_path == ""
    defaultAM263pxSDK = 'C:\ti\mcu_plus_sdk_am263px_26_00_00_06';
else
    defaultAM263pxSDK = config.am263px_sdk_path;
end

if useDefaults || isempty(config.am261x_sdk_path) || config.am261x_sdk_path == ""
    defaultAM261xSDK = 'C:\ti\mcu_plus_sdk_am261x_26_00_00_06';
else
    defaultAM261xSDK = config.am261x_sdk_path;
end

% Get tool paths from user via dialog
prompt =   {'Enter CCS installated path:',...
    'Enter TI ARM CLANG compiler installated path:',...
    'Enter AM263x MCUSDK installated path:',...
    'Enter AM263Px MCUSDK installated path:',...
    'Enter AM261x MCUSDK installed path:' ,...
    ' '};
dlgtitle = 'Setup AM26x HSP';
fieldsize = [1 100; 1 100; 1 100; 1 100; 1 100; 5 100];
definput = {defaultCCS, ...
    defaultClang, ...
    defaultAM263xSDK,...
    defaultAM263pxSDK,...
    defaultAM261xSDK,...
    'Please note: It is not mandatory to install all MCUSDKs. You may install the MCUSDK for at least one device and enter the corresponding path. For automated setup without prompts, use hsp_am26x_setup_cli.m.'};
tool_install_path = inputdlg(prompt,dlgtitle,fieldsize,definput);

if isempty(tool_install_path)
    disp('Setup cancelled by user.');
else
    % Call the CLI setup function with the provided paths
    % This handles validation, saving config, adding paths, etc.
    try
        hsp_am26x_setup_cli('CCSPath', tool_install_path{1}, ...
            'TIARMClangPath', tool_install_path{2}, ...
            'AM263xSDKPath',  tool_install_path{3}, ...
            'AM263pxSDKPath', tool_install_path{4}, ...
            'AM261xSDKPath',  tool_install_path{5});
    catch ME
        error('Setup failed: %s\n You need to re-run hsp_am26x_setup.m or hsp_am26x_setup_cli.m to use the HSP\n', ME.message);
    end
end

end
