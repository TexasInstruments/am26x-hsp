function hsp_am26x_setup_cli(options)
% HSP_AM26X_SETUP_CLI Command-line setup using paths from config or arguments
%
%   hsp_am26x_setup_cli() performs an automated installation of the
%   AM26x Target, peripheral device driver blocks, and toolchain using the
%   default paths stored in hsp_am26x_config.json. This function is designed
%   for automation and command-line usage without user prompts.
%
%   hsp_am26x_setup_cli(Name=Value) allows overriding specific paths using
%   named parameters. Only the specified paths will be overridden; others
%   will be loaded from the configuration file.
%
%   Parameters (all optional):
%       CCSPath        - Path to Code Composer Studio installation
%       TIARMClangPath - Path to TI ARM CLANG compiler
%       AM263xSDKPath  - Path to AM263x MCU SDK installation
%       AM263pxSDKPath - Path to AM263Px MCU SDK installation
%       AM261xSDKPath  - Path to AM261x MCU SDK installation
%
%   Examples:
%       % Use all default paths from config
%       hsp_am26x_setup_cli
%
%       % Override only AM263x SDK path
%       hsp_am26x_setup_cli(AM263xSDKPath='C:/ti/mcu_plus_sdk_am263x_26_00_00_06')
%
%       % Override multiple paths
%       hsp_am26x_setup_cli(CCSPath='C:/ti/ccs2050', AM263xSDKPath='C:/ti/mcu_plus_sdk_am263x_26_00_00_06')
%
%       % Override all paths
%       hsp_am26x_setup_cli(CCSPath='C:/ti/ccs2050', ...
%                           TIARMClangPath='C:/ti/ccs2050/ccs/tools/compiler/ti-cgt-armllvm_4.0.4.LTS', ...
%                           AM263xSDKPath='C:/ti/mcu_plus_sdk_am263x_26_00_00_06', ...
%                           AM263pxSDKPath='C:/ti/mcu_plus_sdk_am263px_26_00_00_06', ...
%                           AM261xSDKPath='C:/ti/mcu_plus_sdk_am261x_26_00_00_06')
%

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

% Parse input arguments with named parameters
arguments
    options.CCSPath        (1,1) string = ""
    options.TIARMClangPath (1,1) string = ""
    options.AM263xSDKPath  (1,1) string = ""
    options.AM263pxSDKPath (1,1) string = ""
    options.AM261xSDKPath  (1,1) string = ""
end

disp('HSP AM26x setup...');

% Get path of this file (same as target path)
tmp_Fullpath = mfilename('fullpath');
[tgtDir, ~] = fileparts(tmp_Fullpath);

% Validate path for spaces (which causes errors when compiling source code inside target folder)
if ~contains(tgtDir,' ')
    disp('Path validation: Success!');
else
    disp('Path validation: Failed.');
    disp('Please install the package in a valid path (without spaces) and try again');
    error('hsp_am26x:invalidPath', ...
        'Installation path contains spaces: %s\nPlease reinstall to a path without spaces.', tgtDir);
end

% Add paths to the MATLAB environment using helper function
addHSPPaths(tgtDir);

% Load configuration from JSON file
try
    config = am263x.setup.getConfig();
    disp('JSON Configuration loaded successfully');
catch ME
    fprintf('Failed to load configuration file: %s\n', ME.message);
    config = struct();
end

% Extract paths: named arguments take priority over config file values
if options.CCSPath ~= ""
    ccsPath = char(options.CCSPath);
elseif isfield(config, 'ccs_install_path')
    ccsPath = config.ccs_install_path;
else
    ccsPath = "";
end

if options.TIARMClangPath ~= ""
    tiArmClangPath = char(options.TIARMClangPath);
elseif isfield(config, 'ti_arm_clang_path')
    tiArmClangPath = config.ti_arm_clang_path;
else
    tiArmClangPath = "";
end

if options.AM263xSDKPath ~= ""
    am263xSDKPath = char(options.AM263xSDKPath);
elseif isfield(config, 'am263x_sdk_path')
    am263xSDKPath = config.am263x_sdk_path;
else
    am263xSDKPath = "";
end

if options.AM263pxSDKPath ~= ""
    am263pxSDKPath = char(options.AM263pxSDKPath);
elseif isfield(config, 'am263px_sdk_path')
    am263pxSDKPath = config.am263px_sdk_path;
else
    am263pxSDKPath = "";
end

if options.AM261xSDKPath ~= ""
    am261xSDKPath = char(options.AM261xSDKPath);
elseif isfield(config, 'am261x_sdk_path')
    am261xSDKPath = config.am261x_sdk_path;
else
    am261xSDKPath = "";
end

% Validate that the paths exist
try
    am263x.setup.validatePaths(ccsPath, tiArmClangPath, am263xSDKPath, am263pxSDKPath, am261xSDKPath);
catch ME
    error(ME.identifier, 'Setup failed due to invalid paths provided: %s', ME.message);
end

% Save the paths to configuration file for future use
try
    am263x.setup.setConfig(ccsPath, tiArmClangPath, am263xSDKPath, am263pxSDKPath, am261xSDKPath);
catch ME
    warning(ME.identifier, 'Could not save configuration: %s', ME.message);
end

% Display loaded paths
disp('Using the following paths:');
fprintf('  CCS:             %s\n', ccsPath);
fprintf('  TI ARM CLANG:    %s\n', tiArmClangPath);
fprintf('  AM263x SDK:      %s\n', am263xSDKPath);
fprintf('  AM263Px SDK:     %s\n', am263pxSDKPath);
fprintf('  AM261x SDK:      %s\n', am261xSDKPath);

% Build tool_install_path cell array (same structure the toolchain setup files expect)
% Index 1: CCS, Index 2: TI ARM CLANG, Index 3: AM263x SDK,
% Index 4: AM263Px SDK, Index 5: AM261x SDK, Index 6: note text
tool_install_path = {
    ccsPath;
    tiArmClangPath;
    am263xSDKPath;
    am263pxSDKPath;
    am261xSDKPath;
    'Please note: It is not mandatory to install all MCUSDKs. You may install the MCUSDK for at least one device and enter the corresponding path.'
    };

% Save tool paths as .mat files (one per device variant)
save(fullfile(tgtDir, 'toolchain', 'am263x', '+matlabshared', '+toolchain', '+ti_arm_clang', 'tool_install_paths.mat'), "tool_install_path");
save(fullfile(tgtDir, 'toolchain', 'am263px', '+matlabshared', '+toolchain', '+ti_arm_clang', 'tool_install_paths.mat'), "tool_install_path");
save(fullfile(tgtDir, 'toolchain', 'am261x', '+matlabshared', '+toolchain', '+ti_arm_clang', 'tool_install_paths.mat'), "tool_install_path");

%Save the paths added to the MATLAB environment
savepath;

%Refresh to let the target be discovered (take effect) in the same MATLAB session
sl_refresh_customizations;

fprintf('\nSetup complete! To get started, explore the example models in the /examples/ folder.\n');

end

%% Helper function to add HSP paths to the MATLAB environment
function addHSPPaths(tgtDir)

addpath(tgtDir);
addpath(fullfile(tgtDir, 'registry'));
addpath(fullfile(tgtDir, 'src'));
addpath(genpath(fullfile(tgtDir, 'blocks')));
addpath(genpath(fullfile(tgtDir, 'examples')));
addpath(genpath(fullfile(tgtDir, 'toolchain')));
addpath(genpath(fullfile(tgtDir, 'doc')));
addpath(fullfile(tgtDir, 'code_replacement'));
addpath(fullfile(tgtDir, 'sl_cus'));
disp('Installed AM26x HSP and device driver blocks!');

setpref('AM26xPref','COMport', 'COM1');
setpref('AM26xPref','Baud', '115200');
setpref('AM26xPref', 'PILHardware', 'AM263X');
% Set clock to 200 Mhz, most AM26x devices have this as default part of boot software
setpref('AM26xPref', 'Clock', '200000000');
setpref('AM26xPref', 'SuppressWidgetChangedInfo', false);
setpref('AM26xPref', 'Core', 'Core0');


end
