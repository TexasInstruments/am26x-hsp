classdef DAC_AM263PX < matlab.System & coder.ExternalDependency
    %
    % System object template for a sink block.
    %
    % This template includes most, but not all, possible properties,
    % attributes, and methods that you can implement for a System object in
    % Simulink.
    %
    % NOTE: When renaming the class name Sink, the file name and
    % constructor name must be updated to use the class name.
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

    %#codegen
    %#ok<*EMCA>

    properties
        % Public, tunable properties.


    end

    properties (Nontunable)
        % Public, non-tunable properties.

        % DAC Instance
        Module = 'DAC0';
        %Reference Voltage
        Reference_Voltage = 'VREF reference voltage (External)';
        %Load Mode
        Load_Mode = 'Load on next SYSCLK';
        % EPWMSYNCPER Signal
        EPWMSYNCPER_Signal = 'EPWM0SYNCPER';
        % Enable Output
        Enable_Output(1, 1) logical = false;
        % Lock Control Register
        Control_Register (1,1) logical= false;
        %Lock Shadow Register
        Shadow_Register (1,1) logical =false;
        % Lock Output Register
        Output_Register (1,1) logical= false;
        % Initial Shadow Value
        Shadow_Value=0;

    end

    properties (Access = private)
        % Pre-computed constants.

        baseAddr=0;

    end

    properties (Constant, Hidden)
        ModuleSet = matlab.system.StringSet({'DAC0'});
        Reference_VoltageSet = matlab.system.StringSet({'VREF reference voltage (External)', 'VDDA reference voltage (Internal)'});
        Load_ModeSet = matlab.system.StringSet({'Load on next SYSCLK', 'Load on next PWMSYNC specified by SYNCSEL'});
        EPWMSYNCPER_SignalSet = matlab.system.StringSet({'EPWM0SYNCPER', 'EPWM1SYNCPER', 'EPWM2SYNCPER', 'EPWM3SYNCPER', 'EPWM4SYNCPER', 'EPWM5SYNCPER', 'EPWM6SYNCPER', 'EPWM7SYNCPER', 'EPWM8SYNCPER', 'EPWM9SYNCPER', 'EPWM10SYNCPER', 'EPWM11SYNCPER', 'EPWM12SYNCPER', 'EPWM13SYNCPER', 'EPWM14SYNCPER', 'EPWM15SYNCPER', 'EPWM16SYNCPER', 'EPWM17SYNCPER', 'EPWM18SYNCPER', 'EPWM19SYNCPER', 'EPWM20SYNCPER', 'EPWM21SYNCPER', 'EPWM22SYNCPER', 'EPWM23SYNCPER', 'EPWM24SYNCPER', 'EPWM25SYNCPER', 'EPWM26SYNCPER', 'EPWM27SYNCPER', 'EPWM28SYNCPER', 'EPWM29SYNCPER', 'EPWM30SYNCPER', 'EPWM31SYNCPER'});

    end

    properties (Dependent, Access=protected)
        ModuleEnum;
        Reference_VoltageEnum;
        Load_ModeEnum;
        EPWMSYNCPER_SignalEnum;
    end

    methods
        % Constructor
        function obj = DAC_AM263PX(varargin)
            % Support name-value pair arguments when constructing the object.
            setProperties(obj,nargin,varargin{:});
        end

        function ret = get.ModuleEnum(obj)
            switch obj.Module
                case 'DAC0', ret = uint16(0);
                otherwise,   ret = uint16(1);
            end
        end

        function ret = get.Reference_VoltageEnum(obj)
            switch obj.Reference_Voltage
                case 'VREF reference voltage (External)',  ret = uint16(0);
                case 'VDDA reference voltage (Internal)',  ret = uint16(1);
                otherwise,                                ret = uint16(0);
            end
        end

        function ret = get.Load_ModeEnum(obj)
            switch obj.Load_Mode
                case 'Load on next sysclk',                              ret = uint16(0);
                case 'Load on next PWMSYNC specified by SYNCSEL',        ret = uint16(1);
                otherwise,                                               ret = uint16(0);
            end
        end

        function ret = get.EPWMSYNCPER_SignalEnum(obj)
            keys = {'EPWM0SYNCPER','EPWM1SYNCPER','EPWM2SYNCPER','EPWM3SYNCPER','EPWM4SYNCPER','EPWM5SYNCPER','EPWM6SYNCPER','EPWM7SYNCPER','EPWM8SYNCPER','EPWM9SYNCPER','EPWM10SYNCPER','EPWM11SYNCPER','EPWM12SYNCPER','EPWM13SYNCPER','EPWM14SYNCPER','EPWM15SYNCPER','EPWM16SYNCPER','EPWM17SYNCPER','EPWM18SYNCPER','EPWM19SYNCPER','EPWM20SYNCPER','EPWM21SYNCPER','EPWM22SYNCPER','EPWM23SYNCPER','EPWM24SYNCPER','EPWM25SYNCPER','EPWM26SYNCPER','EPWM27SYNCPER','EPWM28SYNCPER','EPWM29SYNCPER','EPWM30SYNCPER','EPWM31SYNCPER'};
            vals = uint16([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31]);
            idx  = find(strcmp(obj.EPWMSYNCPER_Signal, keys), 1);
            if isempty(idx); ret = uint16(0); else; ret = vals(idx); end
        end



    end

    methods (Static, Access=protected)
        function simMode = getSimulateUsingImpl(~)
            simMode = 'Interpreted execution';
        end

        function isVisible = showSimulateUsingImpl
            isVisible = false;
        end

        function groups = getPropertyGroupsImpl
            General = matlab.system.display.SectionGroup(...
                'Title', ' General', ...
                'PropertyList',  {'Reference_Voltage', 'Load_Mode', 'EPWMSYNCPER_Signal', 'Shadow_Value', 'Enable_Output', 'Control_Register', 'Shadow_Register', 'Output_Register'});

            groups = General;

        end

        function header = getHeaderImpl()
            header = matlab.system.display.Header(...s
                'Title','Type 1.2 DAC',...
                'Text', sprintf('%s\n\n%s','DAC Block for converting Digital value to Analog'),...
                'ShowSourceLink', false);
        end


    end

    methods (Access=protected)
        function setupImpl(obj)
            if isempty(coder.target)
                % Place simulation setup code here
            else
                % Call C-function implementing device initialization
                % coder.cinclude('sink.h');
                % coder.ceval('sink_init');
                coder.cinclude('MW_DAC.h');
                obj.baseAddr= coder.opaque('uint32_T', 'CSL_CONTROLSS_DAC0_U_BASE ');
                dac_setup_struct = struct('base', obj.baseAddr, 'DACRef', uint16(obj.Reference_VoltageEnum), 'LoadMode', uint16(obj.Load_ModeEnum), 'PWMSyncSignal', uint16(obj.EPWMSYNCPER_SignalEnum), 'Enable_output', obj.Enable_Output, 'ShdwValue', uint16(obj.Shadow_Value), 'DACLockControl', obj.Control_Register, 'DACLockOutput', obj.Output_Register, 'DACLockShadow', obj.Shadow_Register);
                coder.cstructname(dac_setup_struct, 'DACSetupStruct', 'extern', 'HeaderFile', 'MW_DAC.h');
                coder.ceval('DAC_setup', coder.ref(dac_setup_struct));
            end
        end

        function stepImpl(obj,u)
            if isempty(coder.target)
                % Place simulation output code here
            else
                % Call C-function implementing device output
                %coder.ceval('sink_output',u);
                if ((u >= 0) && (u <= 4095))
                    coder.ceval('DAC_setShadowValue',obj.baseAddr, u)
                elseif u >=4096
                    coder.ceval('DAC_setShadowValue',obj.baseAddr, 0)
                end
            end
        end

        function releaseImpl(obj)
            if isempty(coder.target)
                % Place simulation termination code here
            else
                % Call C-function implementing device termination
                %coder.ceval('sink_terminate');
                coder.ceval('DAC_release', obj.baseAddr);
            end
        end

        function flag = isInactivePropertyImpl(obj,propertyName)
            if (strcmp(propertyName, 'EPWMSYNCPER_Signal') && isequal(obj.Load_Mode, 'Load on next SYSCLK'))
                flag = true;
            else
                flag = false;
            end

        end
    end

    methods (Access=protected)
        %% Define input properties
        function num = getNumInputsImpl(~)
            num = 1;
        end

        function num = getNumOutputsImpl(~)
            num = 0;
        end

        function varargout = getInputNamesImpl(~)
            varargout = cell(1,1);
            index = 1;
            varargout{index} = 'DIN';
        end



        function flag = isInputSizeMutableImpl(~,~)
            flag = false;
        end

        function flag = isInputComplexityMutableImpl(~,~)
            flag = false;
        end

        % function validateInputsImpl(~, u)
        %     if isempty(coder.target)
        %         % Run input validation only in Simulation
        %         validateattributes(u,{'double'},{'scalar'},'','u');
        %     end
        % end

        function validatePropertiesImpl(obj)
            if (obj.Shadow_Value>4095)|| (obj.Shadow_Value<0)
                error("Value should lie in the range of 0 to 4095");
            end
        end

        function icon = getIconImpl(~)
            % Define a string as the icon for the System block in Simulink.
            icon = {'DAC', 'Type 1P2'};
        end
    end



    methods (Static)
        function name = getDescriptiveName()
            name = 'DAC';
        end

        function b = isSupportedContext(context)
            b = context.isCodeGenTarget('rtw');
        end

        function updateBuildInfo(buildInfo, context)
            if context.isCodeGenTarget('rtw')
                % Update buildInfo
                srcDir = fullfile(fileparts(mfilename('fullpath')),'src');
                includeDir = fullfile(fileparts(mfilename('fullpath')),'include');
                addIncludePaths(buildInfo,includeDir);
                addIncludeFiles(buildInfo, 'MW_DAC.h', includeDir);
                addSourceFiles(buildInfo, 'MW_DAC.c', srcDir);
                % Use the following API's to add include files, sources and
                % linker flags
                %addIncludeFiles(buildInfo,'source.h',includeDir);
                %addSourceFiles(buildInfo,'source.c',srcDir);
                %addLinkFlags(buildInfo,{'-lSource'});
                %addLinkObjects(buildInfo,'sourcelib.a',srcDir);
                %addCompileFlags(buildInfo,{'-D_DEBUG=1'});
                %addDefines(buildInfo,'MY_DEFINE_1')
            end
        end
    end
end

