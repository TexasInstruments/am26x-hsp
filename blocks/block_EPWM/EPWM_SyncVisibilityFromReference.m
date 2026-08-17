function EPWM_SyncVisibilityFromReference(ref_blk, target_lib, target_blk)
% EPWM_SyncVisibilityFromReference  Copy visibility state from a reference
% block to a target block, parameter by parameter.
%
% USAGE
% -----
%   EPWM_SyncVisibilityFromReference(...
%       'epwm_261x_internal/EPWM_261x_backup', ...
%       'peripheral_library_blocks_am261x', ...
%       'EPWM')
%
% HOW IT WORKS
% ------------
% Reads the Visible property of every mask parameter on the reference block
% and sets the same visibility on the matching parameter of the target block.
% Parameters that exist only on target (not reference) are left unchanged.
% Parameters that exist only on reference (not target) are reported.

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


if nargin < 1, ref_blk    = 'epwm_261x_internal/EPWM_261x_backup'; end
if nargin < 2, target_lib = 'peripheral_library_blocks_am261x'; end
if nargin < 3, target_blk = 'EPWM'; end

target_path = [target_lib '/' target_blk];

% Load libraries if needed
ref_lib = strtok(ref_blk, '/');
if ~bdIsLoaded(ref_lib)
    load_system(ref_lib);
end
if ~bdIsLoaded(target_lib)
    load_system(target_lib);
end
set_param(target_lib, 'Lock', 'off');

fprintf('\n=== EPWM_SyncVisibilityFromReference ===\n');
fprintf('Reference : %s\n', ref_blk);
fprintf('Target    : %s\n\n', target_path);

% Get masks
ref_msk    = Simulink.Mask.get(ref_blk);
target_msk = Simulink.Mask.get(target_path);

ref_params    = ref_msk.Parameters;
target_params = target_msk.Parameters;

% Build target param name->object map
target_map = containers.Map();
for i = 1:numel(target_params)
    target_map(target_params(i).Name) = target_params(i);
end

% Counters
n_set     = 0;
n_match   = 0;
n_missing = 0;
n_diff    = 0;

% Sync visibility from reference to target
for i = 1:numel(ref_params)
    rp   = ref_params(i);
    name = rp.Name;
    ref_vis = rp.Visible;  % 'on' or 'off'

    if target_map.isKey(name)
        tp = target_map(name);
        if ~strcmp(tp.Visible, ref_vis)
            tp.Visible = ref_vis;
            fprintf('[SET] %-50s  ref=%s -> target=%s\n', ...
                name, ref_vis, tp.Visible);
            n_set = n_set + 1;
            n_diff = n_diff + 1;
        else
            n_match = n_match + 1;
        end
    else
        fprintf('[REF_ONLY] %s  (not in target - skipped)\n', name);
        n_missing = n_missing + 1;
    end
end

% Report params in target but not in reference
ref_names = {ref_params.Name};
for i = 1:numel(target_params)
    if ~ismember(target_params(i).Name, ref_names)
        fprintf('[TGT_ONLY] %s  (not in reference - left unchanged)\n', ...
            target_params(i).Name);
    end
end

fprintf('\n--- Summary ---\n');
fprintf('Visibility changed : %d\n', n_set);
fprintf('Already matching   : %d\n', n_match);
fprintf('Ref only (skipped) : %d\n', n_missing);

save_system(target_lib);
fprintf('Library saved.\n\n');
end