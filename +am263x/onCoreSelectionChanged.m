function onCoreSelectionChanged(hObj, hDlg, tag, desc)
%ONCORESELECTIONCHANGED Callback for Core Selection parameter.
%   Wraps widgetChangedCallback, updates AM26xPref preference.
%   setpref called here only - not in isVisibleCoreN.
%   Shows non-modal msgbox that auto-closes after 5 seconds.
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

hCS = hObj.getConfigSet();

% Standard store to CoderTargetData
codertarget.targethardware.doWidgetChangedCallback(hObj, hDlg, tag, desc);

% Update AM26xPref preference ONCE here only
coreStr = codertarget.data.getParameterValue(hCS, 'CpuInfo.CoreSelection');
setpref('AM26xPref', 'Core', coreStr);

% Show non-modal msgbox - auto closes after 5 seconds
try
    if ~isempty(msgTimer) && isvalid(msgTimer)
        stop(msgTimer);
        delete(msgTimer);
    end
    if isempty(msgHandle) || ~isvalid(msgHandle)
        msgHandle = msgbox(...
            ['Value saved to configuration.' newline ...
            'Display may not reflect latest changes immediately.' newline newline ...
            'Press Apply in configuration parameters to observe right change.'], ...
            'AM26xx Setings Info (Auto close in 5 seconds)', 'help', 'non-modal');
    end
    msgTimer = timer('ExecutionMode', 'singleShot', ...
        'StartDelay', 5, ...
        'TimerFcn', @(t,e) loc_closeMsgbox(msgHandle, msgTimer));
    start(msgTimer);
catch
    % Silent fail
end
end

function loc_closeMsgbox(h, msgTimer)
try
    if ~isempty(h) && isvalid(h)
        delete(h);
    end
    stop(msgTimer);
    delete(msgTimer);
catch
end
end
