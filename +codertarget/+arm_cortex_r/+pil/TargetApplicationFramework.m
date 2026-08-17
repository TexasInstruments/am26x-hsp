classdef TargetApplicationFramework < rtw.pil.RtIOStreamApplicationFramework
    %TARGETAPPLICATIONFRAMEWORK is an example target connectivity configuration class

    %  Copyright (C) 2026 Texas Instruments Incorporated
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

    methods
        function this = TargetApplicationFramework(componentArgs)
            narginchk(1, 1);
            % call super class constructor
            this@rtw.pil.RtIOStreamApplicationFramework(componentArgs);

            % To build the PIL application you must specify a main.c file.
            % The following PIL main.c files are provided and can be
            % added to the application framework via the "addPILMain"
            % method:
            %
            % 1) A main.c adapted for on-target PIL and suitable
            %    for most PIL implementations. Select by specifying
            %    'target' argument to "addPILMain" method.
            %
            % 2) A main.c adapted for host-based PIL such as the
            %    "mypil" host example. Select by specifying 'host'
            %    argument to "addPILMain" method.
            this.addPILMain('target');

            % Additional source and library files to include in the build
            % must be added to the BuildInfo property

            % Get the BuildInfo object to update
            buildInfo = this.getBuildInfo;
            hCS = this.getComponentArgs.getConfigInterface.getConfig;


            % Add device driver files to implement the target-side of the
            % host-target rtIOStream communications channel

            rootDir = codertarget.arm_cortex_r.internal.getRootDir;
            srcpath = fullfile(rootDir, 'src');
            buildInfo.addSourcePaths(srcpath);

            TargetHardware = get_param(hCS, 'HardwareBoard');

            if(contains(TargetHardware, 'AM263X'))
                buildInfo.addIncludeFiles({'rtiostream.h', 'am263x_main.h'}, fullfile(rootDir, 'include'));
                buildInfo.addSourceFiles({'rtiostream_serial_am263.c', 'am263x_init.c'}, fullfile(rootDir, 'src'));
            elseif(contains(TargetHardware, 'AM263PX'))
                buildInfo.addIncludeFiles({'rtiostream.h', 'am263px_main.h'}, fullfile(rootDir, 'include'));
                buildInfo.addSourceFiles({'rtiostream_serial_am263p.c', 'am263px_init.c'}, fullfile(rootDir, 'src'));
            elseif(contains(TargetHardware, 'AM261X'))
                buildInfo.addIncludeFiles({'rtiostream.h', 'am261x_main.h'}, fullfile(rootDir, 'include'));
                buildInfo.addSourceFiles({'rtiostream_serial_am261.c', 'am261x_init.c'}, fullfile(rootDir, 'src'));
            end

        end
    end
end
