function validatePaths(ccsPath, tiArmClangPath, am263xSDKPath, am263pxSDKPath, am261xSDKPath)
%VALIDATEPATHS Validate that all required tool paths exist
%
%   am263x.setup.validatePaths(ccsPath, tiArmClangPath, am263xSDKPath, am263pxSDKPath, am261xSDKPath)
%   validates the provided paths exist on the filesystem. Throws an error for
%   missing required paths (TI ARM CLANG, at least one SDK). Issues warnings for
%   optional paths (CCS) that are provided but invalid.
%
%   Parameters:
%       ccsPath         - Path to Code Composer Studio (optional)
%       tiArmClangPath  - Path to TI ARM CLANG compiler (required)
%       am263xSDKPath   - Path to AM263x MCU SDK (optional, but at least one SDK required)
%       am263pxSDKPath  - Path to AM263Px MCU SDK (optional, but at least one SDK required)
%       am261xSDKPath   - Path to AM261x MCU SDK (optional, but at least one SDK required)
%
%   Example:
%       am263x.setup.validatePaths('C:/ti/ccs2050', ...
%           'C:/ti/ccs2050/ccs/tools/compiler/ti-cgt-armllvm_4.0.4.LTS', ...
%           'C:/ti/mcu_plus_sdk_am263x_26_00_00_06', ...
%           'C:/ti/mcu_plus_sdk_am263px_26_00_00_06', ...
%           'C:/ti/mcu_plus_sdk_am261x_26_00_00_06');
%
%   See also: am263x.setup.getConfig, am263x.setup.setConfig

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
    error('am26x:validatePaths:MissingInput', ...
        'Five paths are required.\nUsage: am263x.setup.validatePaths(ccsPath, tiArmClangPath, am263xSDKPath, am263pxSDKPath, am261xSDKPath)');
end

% Convert to char if needed
if isstring(ccsPath),        ccsPath        = char(ccsPath);        end
if isstring(tiArmClangPath), tiArmClangPath = char(tiArmClangPath); end
if isstring(am263xSDKPath),  am263xSDKPath  = char(am263xSDKPath);  end
if isstring(am263pxSDKPath), am263pxSDKPath = char(am263pxSDKPath); end
if isstring(am261xSDKPath),  am261xSDKPath  = char(am261xSDKPath);  end

errors   = {};
warnings = {};

% CCS path: optional — warn only if a non-empty path is provided but invalid
if ~isempty(ccsPath) && ccsPath ~= ""
    if ~exist(ccsPath, 'dir')
        warnings{end+1} = sprintf('CCS installation path does not exist: %s', ccsPath);
        warnings{end+1} = 'CCS not found. Only build functionality will be available (deployment and CCS project creation not possible).';
    end
end

% TI ARM CLANG path: required
if isempty(tiArmClangPath) || tiArmClangPath == ""
    errors{end+1} = 'TI ARM CLANG compiler path is required but was not provided.';
elseif ~exist(tiArmClangPath, 'dir')
    errors{end+1} = sprintf('TI ARM CLANG compiler path does not exist: %s', tiArmClangPath);
end

% SDK paths: at least one must be valid
sdkNames  = {'AM263x',  'AM263Px',  'AM261x'};
sdkPaths  = {am263xSDKPath, am263pxSDKPath, am261xSDKPath};
sdkValid  = false(1, 3);

for i = 1:3
    p = sdkPaths{i};
    if ~isempty(p) && p ~= ""
        if exist(p, 'dir')
            sdkValid(i) = true;
        else
            warnings{end+1} = sprintf('%s SDK path does not exist: %s', sdkNames{i}, p);
        end
    end
end

if ~any(sdkValid)
    errors{end+1} = 'At least one MCU SDK path (AM263x, AM263Px, or AM261x) must be provided and valid.';
end

% Display warnings
if ~isempty(warnings)
    fprintf('\n');
    fprintf('========================================\n');
    fprintf('PATH VALIDATION WARNINGS\n');
    fprintf('========================================\n');
    for i = 1:length(warnings)
        fprintf('  %d. %s\n', i, warnings{i});
    end
    fprintf('========================================\n\n');
end

% Throw on errors
if ~isempty(errors)
    errorMsg = 'Path validation failed:\n';
    for i = 1:length(errors)
        errorMsg = sprintf('%s  %d. %s\n', errorMsg, i, errors{i});
    end
    errorMsg = sprintf('%s\nPlease verify that all tools are installed at the specified paths.', errorMsg);
    error('am26x:validatePaths:InvalidPaths', '%s', errorMsg);
end

fprintf('Path validation completed successfully\n');

end
