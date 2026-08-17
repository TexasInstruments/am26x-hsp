function config = getConfig()
%GETCONFIG Load configuration from JSON file
%
%   config = am263x.setup.getConfig() loads the HSP configuration from the
%   hsp_am26x_config.json file. Returns a structure with the configuration
%   paths. Empty strings ("") are returned for optional fields that were
%   not configured.
%
%   Returns:
%       config - Structure containing configuration paths:
%                .ccs_install_path    (may be empty string if not configured)
%                .ti_arm_clang_path   (may be empty string if not configured)
%                .am263x_sdk_path     (may be empty string if not configured)
%                .am263px_sdk_path    (may be empty string if not configured)
%                .am261x_sdk_path     (may be empty string if not configured)
%
%   Example:
%       config = am263x.setup.getConfig();
%       if ~isempty(config.ti_arm_clang_path) && config.ti_arm_clang_path ~= ""
%           fprintf('TI ARM CLANG: %s\n', config.ti_arm_clang_path);
%       end
%
%   See also: am263x.setup.setConfig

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

% Get the HSP root directory using the existing utility function
hspDir = am263x.getTargetRoot();

% Path to config file
configFile = fullfile(hspDir, 'hsp_am26x_config.json');

% Check if config file exists
if ~exist(configFile, 'file')
    error('am26x:getConfig:FileNotFound', ...
        'Configuration file not found: %s\n', configFile);
end

try
    % Read JSON file
    fid = fopen(configFile, 'r');
    if fid == -1
        error('am26x:getConfig:CannotOpen', ...
            'Cannot open configuration file: %s', configFile);
    end

    rawData = fread(fid, inf, 'char=>char')';
    fclose(fid);

    % Parse JSON
    jsonData = jsondecode(rawData);

    % Extract paths, handling missing fields gracefully
    if isfield(jsonData.paths, 'ccs_install_path')
        config.ccs_install_path = jsonData.paths.ccs_install_path;
    else
        config.ccs_install_path = "";
    end

    if isfield(jsonData.paths, 'ti_arm_clang_path')
        config.ti_arm_clang_path = jsonData.paths.ti_arm_clang_path;
    else
        config.ti_arm_clang_path = "";
    end

    if isfield(jsonData.paths, 'am263x_sdk_path')
        config.am263x_sdk_path = jsonData.paths.am263x_sdk_path;
    else
        config.am263x_sdk_path = "";
    end

    if isfield(jsonData.paths, 'am263px_sdk_path')
        config.am263px_sdk_path = jsonData.paths.am263px_sdk_path;
    else
        config.am263px_sdk_path = "";
    end

    if isfield(jsonData.paths, 'am261x_sdk_path')
        config.am261x_sdk_path = jsonData.paths.am261x_sdk_path;
    else
        config.am261x_sdk_path = "";
    end

catch ME
    error('am26x:getConfig:ParseError', ...
        'Failed to parse configuration file: %s', ME.message);
end

end
