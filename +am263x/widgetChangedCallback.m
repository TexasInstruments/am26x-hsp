function widgetChangedCallback(hObj, hDlg, tag, desc)
%WIDGETCHANGEDCALLBACK Custom callback for AM26x parameters.
%   Uses codertarget.targethardware.doWidgetChangedCallback to avoid
%   recursion. Shows non-modal msgbox that auto-closes after 5 seconds.
%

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


persistent msgHandle msgTimer;
% Store to CoderTargetData - fully qualified to avoid recursion
codertarget.targethardware.doWidgetChangedCallback(hObj, hDlg, tag, desc);

% Check user preference — if suppressed via "Don't show again", skip popup.
% Preference is stored in MATLAB preferences under group 'AM26xx' key
% 'SuppressWidgetChangedInfo'. User sets it by clicking "Don't show again"
% inside the dialog. Reset it any time with:
%   setpref('AM26xx', 'SuppressWidgetChangedInfo', false)

try
    if ispref('AM26xPref', 'SuppressWidgetChangedInfo') && ...
            getpref('AM26xPref', 'SuppressWidgetChangedInfo') == true
        % User opted out — skip popup entirely
        return;
    end
catch
    % If pref check fails for any reason, fall through and show normally
end
% Show non-modal msgbox with "Don't show again" button — auto closes after 5 seconds
try
    if ~isempty(msgTimer) && isvalid(msgTimer)
        stop(msgTimer);
        delete(msgTimer);
    end
    if isempty(msgHandle) || ~isvalid(msgHandle)
        msgHandle = loc_createInfoDialog();
    end
    msgTimer = timer('ExecutionMode', 'singleShot', ...
        'StartDelay', 5, ...
        'TimerFcn', @(t,e) loc_closeMsgbox(msgHandle));
    start(msgTimer);
catch
    % Silent fail - value already saved correctly
end
end

function h = loc_createInfoDialog()
% Creates a non-modal figure with the info message and a
% "Don't show again" checkbox. Returns the figure handle.
h = figure( ...
    'Name',           'AM26xx Info (Auto close in 5 seconds)', ...
    'NumberTitle',    'off', ...
    'MenuBar',        'none', ...
    'ToolBar',        'none', ...
    'Resize',         'off', ...
    'WindowStyle',    'normal', ...
    'Position',       [500 400 420 160], ...
    'CloseRequestFcn', @(src,~) delete(src));

% Info message text
uicontrol(h, ...
    'Style',               'text', ...
    'Units',               'normalized', ...
    'Position',            [0.05 0.45 0.90 0.48], ...
    'HorizontalAlignment', 'left', ...
    'FontSize',            9, ...
    'String',              sprintf(['Value saved to configuration.\n' ...
    'Display may not reflect latest changes immediately.\n\n' ...
    'Press Apply in configuration parameters to observe right change.']));

% "Don't show again" checkbox
uicontrol(h, ...
    'Style',    'checkbox', ...
    'Units',    'normalized', ...
    'Position', [0.05 0.18 0.65 0.18], ...
    'FontSize', 9, ...
    'String',   'Don''t show this message again', ...
    'Tag',      'chkSuppress', ...
    'Value',    0);

% OK button
uicontrol(h, ...
    'Style',    'pushbutton', ...
    'Units',    'normalized', ...
    'Position', [0.72 0.06 0.23 0.20], ...
    'FontSize', 9, ...
    'String',   'OK', ...
    'Callback', @(~,~) loc_onOK(h));
end

function loc_onOK(h)
% Called when user clicks OK.
% Saves suppression preference if "Don't show again" is checked.
try
    chk = findobj(h, 'Tag', 'chkSuppress');
    if ~isempty(chk) && chk.Value == 1
        setpref('AM26xPref', 'SuppressWidgetChangedInfo', true);
        disp('AM26xx: Widget changed info dialog suppressed.');
        disp('        To re-enable run: setpref(''AM26xPref'', ''SuppressWidgetChangedInfo'', false)');
    end
catch
end
loc_closeMsgbox(h);
end

function loc_closeMsgbox(h)
try
    if ~isempty(h) && isvalid(h)
        delete(h);
    end
catch
end
end