classdef GPIO_OUT_AM263PX < matlab.System & coder.ExternalDependency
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

        %GPIO Pin
        GPIO_Pin = 'GPIO0';
        %Interrupt Trigger
        Trigger_Type = 'None';
        %Enable Interrupt
        GPIOEnableInterrupt (1, 1) logical = false;

    end

    properties (Access = private)
        % Pre-computed constants.
        GPIOInstanceAddress;
    end

    properties(Constant,Hidden)
        GPIO_PinSet = matlab.system.StringSet({'GPIO0', 'GPIO1', 'GPIO2', 'GPIO3', 'GPIO4', 'GPIO5', 'GPIO6', 'GPIO7', 'GPIO8', 'GPIO9', 'GPIO10', 'GPIO11', 'GPIO12', 'GPIO13', 'GPIO14', 'GPIO15', 'GPIO16', 'GPIO17', 'GPIO18', 'GPIO19', 'GPIO20', 'GPIO21', 'GPIO22', 'GPIO23', 'GPIO24', 'GPIO25', 'GPIO26', 'GPIO27', 'GPIO28', 'GPIO29' , 'GPIO30', 'GPIO31', 'GPIO32', 'GPIO33', 'GPIO34', 'GPIO35', 'GPIO36', 'GPIO37', 'GPIO38', 'GPIO39', 'GPIO40', 'GPIO41', 'GPIO42', 'GPIO43', 'GPIO44', 'GPIO45', 'GPIO46', 'GPIO47', 'GPIO48' , 'GPIO49', 'GPIO50', 'GPIO51', 'GPIO52', 'GPIO53', 'GPIO54', 'GPIO55', 'GPIO56', 'GPIO57', 'GPIO58', 'GPIO59', 'GPIO60', 'GPIO61', 'GPIO62', 'GPIO63', 'GPIO64', 'GPIO65', 'GPIO66', 'GPIO67', 'GPIO68' ,'GPIO69', 'GPIO70', 'GPIO71', 'GPIO72', 'GPIO73', 'GPIO74', 'GPIO75', 'GPIO76', 'GPIO77', 'GPIO78', 'GPIO79', 'GPIO80', 'GPIO81', 'GPIO82', 'GPIO83', 'GPIO84', 'GPIO85', 'GPIO86', 'GPIO87', 'GPIO88', 'GPIO89', 'GPIO90', 'GPIO91', 'GPIO92', 'GPIO93', 'GPIO94', 'GPIO95', 'GPIO96', 'GPIO97', 'GPIO98', 'GPIO99', 'GPIO100'});
        Trigger_TypeSet = matlab.system.StringSet({'None', 'Rising Edge', 'Falling Edge', 'Rising and Falling Edge'});
    end

    properties (Dependent, Access=protected)
        GPIO_PinEnum;
        Trigger_TypeEnum;
    end



    methods
        % Constructor
        function obj = GPIO_OUT_AM263PX(varargin)
            % Support name-value pair arguments when constructing the object.
            setProperties(obj,nargin,varargin{:});
        end

        function ret = get.GPIO_PinEnum(obj)
            if strncmp(obj.GPIO_Pin, 'GPIO', 4) && length(obj.GPIO_Pin) > 4
                ret = uint16(real(str2double(obj.GPIO_Pin(5:end))));
            else
                ret = uint16(0);
            end
        end



        function ret = get.Trigger_TypeEnum(obj)
            switch obj.Trigger_Type
                case 'None',                    ret = uint16(0);
                case 'Rising Edge',             ret = uint16(1);
                case 'Falling Edge',            ret = uint16(2);
                case 'Rising and Falling Edge', ret = uint16(3);
                otherwise,                      ret = uint16(0);
            end
        end
    end

    methods (Static, Access = protected)

        function header = getHeaderImpl()
            header = matlab.system.display.Header(...
                'Title','GPIO OUT',...
                'Text', sprintf('%s\n%s','Configure the GPIO output block to be set to a high state or low state depending on input signal'),...
                'ShowSourceLink', false);
        end

        function simMode = getSimulateUsingImpl(~)
            simMode = 'Interpreted execution';
        end

        function isVisible = showSimulateUsingImpl
            isVisible = false;
        end

        function groups = getPropertyGroupsImpl

            General = matlab.system.display.SectionGroup(...
                'Title', ' General', ...
                'PropertyList',  {'GPIO_Pin', 'Trigger_Type', 'GPIOEnableInterrupt'});
            groups = General;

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

                coder.cinclude('MW_GPIOOUT.h');
                obj.GPIOInstanceAddress = coder.opaque('uint32_T', 'CSL_GPIO0_U_BASE');
                gpioout_init_struct = struct('GPIOBaseAddress', obj.GPIOInstanceAddress, 'pinInstance', uint16(obj.GPIO_PinEnum), 'trigType', uint16(obj.Trigger_TypeEnum), 'EnableInterrupt', obj.GPIOEnableInterrupt);
                coder.cstructname(gpioout_init_struct, 'GPIOSetupStruct', 'extern', 'HeaderFile', 'MW_GPIOOUT.h');
                coder.ceval('GPIOOutput_setup', coder.ref(gpioout_init_struct));

                %Move to init.c
                %coder.ceval('util_iomux_config_for_gpio', obj.GPIO_PINS);

            end
        end

        function stepImpl(obj,u)
            if isempty(coder.target)
                % Place simulation output code here
            else
                % Call C-function implementing device output
                %coder.ceval('sink_output',u);

                gpioout_step_struct = struct('GPIOBaseAddress', obj.GPIOInstanceAddress, 'pinInstance', uint16(obj.GPIO_PinEnum), 'input_signal', u);
                coder.cstructname(gpioout_step_struct, 'GPIOOutputStepStruct', 'extern', 'HeaderFile', 'MW_GPIOOUT.h');
                coder.ceval('GPIOOutput_step', coder.ref(gpioout_step_struct));

            end
        end

        function releaseImpl(obj)
            if isempty(coder.target)
                % Place simulation termination code here
            else
                % Call C-function implementing device termination
                %coder.ceval('sink_terminate');

                gpio_release_struct = struct('GPIOBaseAddress', obj.GPIOInstanceAddress, 'pinInstance', uint16(obj.GPIO_PinEnum));
                coder.cstructname(gpio_release_struct, 'GPIOBaseStruct', 'extern', 'HeaderFile', 'MW_GPIOOUT.h');
                coder.ceval('GPIOOutput_release', coder.ref(gpio_release_struct));
            end
        end

        %function flag = isInactivePropertyImpl(obj,propertyName)

        %   if strcmp(propertyName,'GPIO_PINS')
        %      flag = false;
        % else
        %    pin = extract(propertyName, digitsPattern);
        %   pindec = str2double(pin);
        % if pin is in range of GPIO_Group, then active
        %  min = (obj.GPIO_PINS) * 32;
        % max = ((obj.GPIO_PINS) * 32) + 31;
        %if (pindec>=min) && (pindec<=max)
        %   flag = false;
        % else
        %    flag = true;
        % end
        % end

        % end
    end

    methods (Access=protected)
        %% Define input properties
        function num = getNumInputsImpl(~)
            num = 1;
        end

        function num = getNumOutputsImpl(~)
            num = 0;
        end

        function flag = isInputSizeMutableImpl(~,~)
            flag = false;
        end

        function flag = isInputComplexityMutableImpl(~,~)
            flag = false;
        end

        function validateInputsImpl(~, ~)
            if isempty(coder.target)
                % Run input validation only in Simulation

            end
        end

        function icon = getIconImpl(~)
            % Define a string as the icon for the System block in Simulink.
            icon = {'GPIO_OUT'};
        end
    end



    methods (Static)
        function name = getDescriptiveName()
            name = 'GPIO_OUT';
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
                % Use the following API's to add include files, sources and
                % linker flags
                addIncludeFiles(buildInfo,'MW_GPIOOUT.h',includeDir);
                addSourceFiles(buildInfo,'MW_GPIOOUT.c',srcDir);
                %addLinkFlags(buildInfo,{'-lSource'});
                %addLinkObjects(buildInfo,'sourcelib.a',srcDir);
                %addCompileFlags(buildInfo,{'-D_DEBUG=1'});
                %addDefines(buildInfo,'MY_DEFINE_1')
            end
        end
    end
end
