function EPWM_SetCallbacks(lib_name, blk_name, callbacks_class, dry_run)
% EPWM_SetCallbacks  Generic utility to assign mask parameter callbacks
% on any EPWM block to the corresponding Callbacks class static methods.
%
% USAGE
% -----
%   % AM261X
%   EPWM_SetCallbacks('peripheral_library_blocks_am261x', 'EPWM')
%
%   % AM263X
%   EPWM_SetCallbacks('peripheral_library_blocks_am263x', 'EPWM')
%
%   % AM263PX
%   EPWM_SetCallbacks('peripheral_library_blocks_am263px', 'EPWM')
%
%   % Dry run (preview without applying)
%   EPWM_SetCallbacks('peripheral_library_blocks_am261x', 'EPWM', 'EPWM_Callbacks', true)
%
% HOW IT WORKS
% ------------
% For every mask parameter on the block, checks if the Callbacks class
% has a static method with the same name. If yes, sets the callback to:
%   <callbacks_class>.<ParamName>(gcb)
%
% Parameters with no matching method get their callback cleared.
%
% Run this script ONCE after:
%   - Copying a block from one device to another
%   - Adding a new parameter to the block mask
%   - Adding a new callback method to the Callbacks class
%
% Does NOT need to be re-run when changing callback logic inside
% the Callbacks class - those changes take effect immediately.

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

if nargin < 1, lib_name        = 'peripheral_library_blocks_am261x'; end
if nargin < 2, blk_name        = 'EPWM'; end
if nargin < 3, callbacks_class = 'EPWM_Callbacks'; end
if nargin < 4, dry_run         = false; end

blk_path = [lib_name '/' blk_name];

% Load library if not already loaded
if ~bdIsLoaded(lib_name)
    load_system(lib_name);
end

if ~dry_run
    set_param(lib_name, 'Lock', 'off');
end

% Get all mask parameters on the block
msk    = Simulink.Mask.get(blk_path);
params = msk.Parameters;

% Get all public static methods of the Callbacks class
cbk_methods = methods(callbacks_class);

% Helper method names - never set as callbacks directly
% These are internal utilities called by other callbacks, not by Simulink
helper_names = {'setVis','setVisMany','getVal','isOn','isInputPort', ...
    'getStr','switch_port','hideAllXCMPFields'};
helper_prefixes = {'visOnly_'};

% Counters
n_set     = 0;
n_cleared = 0;
n_skip    = 0;

fprintf('\n=== EPWM_SetCallbacks ===\n');
fprintf('Library        : %s\n', lib_name);
fprintf('Block          : %s\n', blk_path);
fprintf('Callbacks class: %s\n', callbacks_class);
fprintf('Dry run        : %d\n\n', dry_run);

for i = 1:numel(params)
    p     = params(i);
    pname = p.Name;

    % Skip helper methods
    is_helper = ismember(pname, helper_names);
    if ~is_helper
        for k = 1:numel(helper_prefixes)
            if startsWith(pname, helper_prefixes{k})
                is_helper = true;
                break;
            end
        end
    end
    if is_helper
        n_skip = n_skip + 1;
        continue;
    end

    % Check if a matching static method exists in the Callbacks class
    has_method = ismember(pname, cbk_methods);

    if has_method
        cb_str = sprintf('%s.%s(gcb)', callbacks_class, pname);
        if dry_run
            fprintf('[DRY] Would set : %-48s -> %s\n', pname, cb_str);
        else
            p.Callback = cb_str;
            fprintf('[SET] %-48s -> %s\n', pname, cb_str);
        end
        n_set = n_set + 1;
    else
        % Clear any stale callback
        if ~isempty(p.Callback)
            if dry_run
                fprintf('[DRY] Would clear: %s\n', pname);
            else
                p.Callback = '';
                fprintf('[CLR] %-48s (no matching method)\n', pname);
            end
            n_cleared = n_cleared + 1;
        end
    end
end

fprintf('\n--- Summary ---\n');
fprintf('Callbacks set    : %d\n', n_set);
fprintf('Callbacks cleared: %d\n', n_cleared);
fprintf('Skipped (helper) : %d\n', n_skip);

if ~dry_run
    save_system(lib_name);
    fprintf('Library saved.\n');
end

fprintf('Done.\n\n');
end