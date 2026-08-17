function setConfig(ccsPath, tiArmClangPath, am263xSDKPath, am263pxSDKPath, am261xSDKPath)
%SETCONFIG Save configuration to JSON file
%
%   am263x.setup.setConfig(ccsPath, tiArmClangPath, am263xSDKPath, am263pxSDKPath, am261xSDKPath)
%   saves the provided paths to the hsp_am26x_config.json file for future use.
%   Empty strings ("") can be provided for optional paths (CCS).
%   At least one of the three SDK paths (am263xSDKPath, am263pxSDKPath, am261xSDKPath) must be provided.
%
%   Parameters:
%       ccsPath         - Path to Code Composer Studio installation (can be "" if not used)
%       tiArmClangPath  - Path to TI ARM CLANG compiler
%       am263xSDKPath   - Path to AM263x MCU SDK installation (can be "" if not installed)
%       am263pxSDKPath  - Path to AM263Px MCU SDK installation (can be "" if not installed)
%       am261xSDKPath   - Path to AM261x MCU SDK installation (can be "" if not installed)
%
%   Example:
%       am263x.setup.setConfig('C:/ti/ccs2050', ...
%                              'C:/ti/ccs2050/ccs/tools/compiler/ti-cgt-armllvm_4.0.4.LTS', ...
%                              'C:/ti/mcu_plus_sdk_am263x_26_00_00_06', ...
%                              'C:/ti/mcu_plus_sdk_am263px_26_00_00_06', ...
%                              'C:/ti/mcu_plus_sdk_am261x_26_00_00_06');
%
%   See also: am263x.setup.getConfig

%  Copyright (C) 2023-2025 Texas Instruments Incorporated.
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

% Validate inputs
if nargin < 5
    error('am26x:setConfig:MissingInput', ...
        'All five arguments are required.\nUsage: am263x.setup.setConfig(ccsPath, tiArmClangPath, am263xSDKPath, am263pxSDKPath, am261xSDKPath)');
end

% Convert to char if needed, preserving empty strings
if isstring(ccsPath),        ccsPath        = char(ccsPath);        end
if isstring(tiArmClangPath), tiArmClangPath = char(tiArmClangPath); end
if isstring(am263xSDKPath),  am263xSDKPath  = char(am263xSDKPath);  end
if isstring(am263pxSDKPath), am263pxSDKPath = char(am263pxSDKPath); end
if isstring(am261xSDKPath),  am261xSDKPath  = char(am261xSDKPath);  end

% At least one SDK path must be provided
if isempty(am263xSDKPath) && isempty(am263pxSDKPath) && isempty(am261xSDKPath)
    error('am26x:setConfig:MissingSDKPath', ...
        'At least one SDK path must be provided (am263xSDKPath, am263pxSDKPath, or am261xSDKPath).');
end

% Get the HSP root directory using the existing utility function
hspDir = am263x.getTargetRoot();

% Path to config file
configFile = fullfile(hspDir, 'hsp_am26x_config.json');

% Create configuration structure
config.version = '1.0.0';
config.description = 'Default configuration paths for AM26x HSP setup';
config.paths.ccs_install_path   = ccsPath;
config.paths.ti_arm_clang_path  = tiArmClangPath;
config.paths.am263x_sdk_path    = am263xSDKPath;
config.paths.am263px_sdk_path   = am263pxSDKPath;
config.paths.am261x_sdk_path    = am261xSDKPath;
config.notes.ccs_install_path   = 'Path to Code Composer Studio installation directory';
config.notes.ti_arm_clang_path  = 'Path to TI ARM CLANG compiler directory';
config.notes.am263x_sdk_path    = 'Path to AM263x MCU SDK installation directory (can be empty if not installed)';
config.notes.am263px_sdk_path   = 'Path to AM263Px MCU SDK installation directory (can be empty if not installed)';
config.notes.am261x_sdk_path    = 'Path to AM261x MCU SDK installation directory (can be empty if not installed)';

try
    % Convert to JSON with pretty formatting
    jsonStr = jsonencode(config);

    % Pretty print JSON (add indentation)
    jsonStr = strrep(jsonStr, ',', sprintf(',\n  '));
    jsonStr = strrep(jsonStr, '{', sprintf('{\n  '));
    jsonStr = strrep(jsonStr, '}', sprintf('\n}'));

    % Write to file
    fid = fopen(configFile, 'w');
    if fid == -1
        error('am26x:setConfig:CannotOpen', ...
            'Cannot open configuration file for writing: %s', configFile);
    end

    fprintf(fid, '%s', jsonStr);
    fclose(fid);

    fprintf('Configuration saved to: %s\n', configFile);

catch ME
    error('am26x:setConfig:WriteFailed', ...
        'Failed to save configuration: %s', ME.message);
end

end
