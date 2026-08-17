classdef GPIO_IN_AM263X < matlab.System & coder.ExternalDependency
    %
    % System object template for a source block.
    %
    % This template includes most, but not all, possible properties,
    % attributes, and methods that you can implement for a System object in
    % Simulink.
    %
    % NOTE: When renaming the class name Source, the file name and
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

        %Sample Time
        SampleTime = 0.1;
        %GPIO Pin
        GPIO_Pin = 'GPIO0';
        %Output Data Type
        Output_DataType = 'Double';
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
        GPIO_PinSet = matlab.system.StringSet({'GPIO0', 'GPIO1', 'GPIO2', 'GPIO3', 'GPIO4', 'GPIO5', 'GPIO6', 'GPIO7', 'GPIO8', 'GPIO9', 'GPIO10', 'GPIO11', 'GPIO12', 'GPIO13', 'GPIO14', 'GPIO15', 'GPIO16', 'GPIO17', 'GPIO18', 'GPIO19', 'GPIO20', 'GPIO21', 'GPIO22', 'GPIO23', 'GPIO24', 'GPIO25', 'GPIO26', 'GPIO27', 'GPIO28', 'GPIO29' , 'GPIO30', 'GPIO31', 'GPIO32', 'GPIO33', 'GPIO34', 'GPIO35', 'GPIO36', 'GPIO37', 'GPIO38', 'GPIO39', 'GPIO40', 'GPIO41', 'GPIO42', 'GPIO43', 'GPIO44', 'GPIO45', 'GPIO46', 'GPIO47', 'GPIO48' , 'GPIO49', 'GPIO50', 'GPIO51', 'GPIO52', 'GPIO53', 'GPIO54', 'GPIO55', 'GPIO56', 'GPIO57', 'GPIO58', 'GPIO59', 'GPIO60', 'GPIO61', 'GPIO62', 'GPIO63', 'GPIO64', 'GPIO65', 'GPIO66', 'GPIO67', 'GPIO68' ,'GPIO69', 'GPIO70', 'GPIO71', 'GPIO72', 'GPIO73', 'GPIO74', 'GPIO75', 'GPIO76', 'GPIO77', 'GPIO78', 'GPIO79', 'GPIO80', 'GPIO81', 'GPIO82', 'GPIO83', 'GPIO84', 'GPIO85', 'GPIO86', 'GPIO87', 'GPIO88', 'GPIO89', 'GPIO90', 'GPIO91', 'GPIO92', 'GPIO93', 'GPIO94', 'GPIO95', 'GPIO96', 'GPIO97', 'GPIO98', 'GPIO99', 'GPIO100', 'GPIO101', 'GPIO102', 'GPIO103', 'GPIO104', 'GPIO105', 'GPIO106', 'GPIO107', 'GPIO108', 'GPIO109', 'GPIO110', 'GPIO111', 'GPIO112', 'GPIO113', 'GPIO114', 'GPIO115', 'GPIO116', 'GPIO117', 'GPIO118', 'GPIO119', 'GPIO120', 'GPIO121', 'GPIO122', 'GPIO123', 'GPIO124', 'GPIO125', 'GPIO126', 'GPIO127', 'GPIO128', 'GPIO129', 'GPIO130', 'GPIO131', 'GPIO132', 'GPIO133', 'GPIO134', 'GPIO135', 'GPIO136', 'GPIO137', 'GPIO138', 'GPIO139', 'GPIO140', 'GPIO141', 'GPIO142', 'GPIO143', 'GPIO144' });
        Output_DataTypeSet = matlab.system.StringSet({'Double', 'Single', 'INT8', 'Unsigned INT8', 'INT16', 'Unsigned INT16', 'INT32', 'Unsigned INT32'});
        Trigger_TypeSet = matlab.system.StringSet({'None', 'Rising Edge', 'Falling Edge', 'Rising and Falling Edge'});
    end

    properties (Dependent, Access=protected)
        GPIO_PinEnum;
        Output_DataTypeEnum;
        Trigger_TypeEnum;
    end

    methods
        % Constructor
        function obj = GPIO_IN_AM263X(varargin)
            % Support name-value pair arguments when constructing the object.
            setProperties(obj,nargin,varargin{:});
        end

        function ret = get.GPIO_PinEnum(obj)
            if strncmp(obj.GPIO_Pin, 'GPIO', 4) && length(obj.GPIO_Pin) > 4
                % Slice the string from the 5th character to the end
                numStr = obj.GPIO_Pin(5:end);

                % str2double is fully supported natively for string/char inputs in codegen
                ret = uint16(real(str2double(numStr)));
            else
                ret = uint16(0);
            end
        end


        function ret = get.Output_DataTypeEnum(obj)
            % Generic: position in the ordered list = 0-based enum value
            types = {'Double','Single','INT8','Unsigned INT8', ...
                'INT16','Unsigned INT16','INT32','Unsigned INT32'};
            idx = find(strcmp(obj.Output_DataType, types), 1);
            if isempty(idx)
                ret = uint16(0);
            else
                ret = uint16(idx - 1);
            end
        end

        function ret = get.Trigger_TypeEnum(obj)
            % Generic: position in the ordered list = 0-based enum value
            triggers = {'None','Rising Edge','Falling Edge','Rising and Falling Edge'};
            idx = find(strcmp(obj.Trigger_Type, triggers), 1);
            if isempty(idx)
                ret = uint16(0);
            else
                ret = uint16(idx - 1);
            end
        end

        function set.SampleTime(obj,newTime)
            % Sample time must be a real scalar value or 2 element array.
            if isreal(newTime) && ...
                    (all(all(isfinite(newTime))) || all(all(isinf(newTime)))) && ... %need to work all dimensions to scalar logical
                    (isscalar(newTime) || numel(newTime) == 2)
                sampleTime = real(newTime);
            else
                error('source:build:InvalidSampleTimeNeedScalar',...
                    'Invalid sample time. Sample time must be a real scalar value or an array of two real values.');
            end
            if sampleTime(1) < 0.0 && sampleTime(1) ~= -1.0
                error('source:build:InvalidSampleTimeNeedPositive',...
                    'Invalid sample time. Sample time must be non-negative or -1 (for inherited).');
            end
            if numel(sampleTime) == 2
                if sampleTime(1) > 0.0 && sampleTime(2) >= sampleTime(1)
                    error('source:build:InvalidSampleTimeNeedSmallerOffset',...
                        'Invalid sample time. Offset must be smaller than period.');
                end
                if sampleTime(1) == -1.0 && sampleTime(2) ~= 0.0
                    error('source:build:InvalidSampleTimeNeedZeroOffset',...
                        'Invalid sample time. When period is -1, offset must be 0.');
                end
                if sampleTime(1) == 0.0 && sampleTime(2) ~= 1.0
                    error('source:build:InvalidSampleTimeNeedOffsetOne',...
                        'Invalid sample time. When period is 0, offset must be 1.');
                end
            end
            obj.SampleTime = sampleTime;
        end
    end

    methods (Static, Access = protected)

        function header = getHeaderImpl()
            header = matlab.system.display.Header(...
                'Title','GPIO IN',...
                'Text', sprintf('%s\n%s','Configure the GPIO input block to read the pin state of the configured GPIO pin'),...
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
                'PropertyList',  {'GPIO_Pin', 'Trigger_Type', 'GPIOEnableInterrupt', 'Output_DataType', 'SampleTime'});
            groups = General;

        end
    end

    methods (Access=protected)

        function st = getSampleTimeImpl(obj)
            if isequal(obj.SampleTime, -1) || isequal(obj.SampleTime, [-1, 0])
                st = matlab.system.SampleTimeSpecification('Type', 'Inherited');
            elseif isequal(obj.SampleTime, [0, 1])
                st = matlab.system.SampleTimeSpecification('Type', 'Fixed In Minor Step');
            else
                if isscalar(obj.SampleTime)
                    sampleTime = obj.SampleTime;
                    offset = 0;
                else
                    sampleTime = obj.SampleTime(1);
                    offset = obj.SampleTime(2);
                end
                st = matlab.system.SampleTimeSpecification('Type', 'Discrete', ...
                    'SampleTime', sampleTime, 'OffsetTime', offset);
            end
        end

        function setupImpl(obj)
            coder.extrinsic('regexp');
            if isempty(coder.target)
                % Place simulation setup code here
            else
                coder.cinclude('MW_GPIOIN.h');
                obj.GPIOInstanceAddress = coder.opaque('uint32_T', 'CSL_GPIO0_U_BASE');
                gpio_init_struct = struct('GPIOBaseAddress', obj.GPIOInstanceAddress, 'pinInstance', uint16(obj.GPIO_PinEnum), 'trigType', uint16(obj.Trigger_TypeEnum), 'EnableInterrupt', obj.GPIOEnableInterrupt);
                coder.cstructname(gpio_init_struct, 'GPIOSetupStruct', 'extern', 'HeaderFile', 'MW_GPIOIN.h');
                coder.ceval('GPIOInput_setup', coder.ref(gpio_init_struct));
                % Call C-function implementing device initialization
                % coder.cinclude('source.h');
                % coder.ceval('source_init');
            end
        end

        function y = stepImpl(obj)
            x = uint16(0);
            if isempty(coder.target)
                % Simulation: return zero cast to the selected output data type
                y = GPIO_IN_AM263X.loc_castOutput(x, obj.Output_DataType);
            else
                % Code generation: read GPIO pin state via C function
                gpio_step_struct = struct('GPIOBaseAddress', obj.GPIOInstanceAddress, ...
                    'pinInstance', uint16(obj.GPIO_PinEnum));
                coder.cstructname(gpio_step_struct, 'GPIOBaseStruct', 'extern', 'HeaderFile', 'MW_GPIOIN.h');
                x = coder.ceval('GPIOInput_step', coder.ref(gpio_step_struct));
                y = GPIO_IN_AM263X.loc_castOutput(x, obj.Output_DataType);
            end
        end

        function releaseImpl(obj)
            if isempty(coder.target)
                % Place simulation termination code here
            else
                % Call C-function implementing device termination
                %coder.ceval('source_terminate');
                gpio_release_struct = struct('GPIOBaseAddress', obj.GPIOInstanceAddress, 'pinInstance', uint16(obj.GPIO_PinEnum), 'EnableInterrupt', obj.GPIOEnableInterrupt);
                coder.cstructname(gpio_release_struct, 'GPIOInputReleaseStruct', 'extern', 'HeaderFile', 'MW_GPIOIN.h');
                coder.ceval('GPIOInput_release', coder.ref(gpio_release_struct));
            end
        end

        %% Define output properties
        function num = getNumInputsImpl(~)
            num = 0;
        end

        function num = getNumOutputsImpl(~)
            num = 1;
        end

        function varargout = isOutputFixedSizeImpl(~,~)
            varargout{1} = true;
        end


        function varargout = isOutputComplexImpl(~)
            varargout{1} = false;
        end

        function varargout = getOutputSizeImpl(~)
            varargout{1} = [1,1];
        end

        function varargout = getOutputDataTypeImpl(obj)
            % Generic: map display name -> MATLAB type string
            keys   = {'Double','Single','INT8','Unsigned INT8', ...
                'INT16','Unsigned INT16','INT32','Unsigned INT32'};
            values = {'double','single','int8','uint8', ...
                'int16','uint16','int32','uint32'};
            idx = find(strcmp(obj.Output_DataType, keys), 1);
            if isempty(idx)
                varargout{1} = 'uint16';
            else
                varargout{1} = values{idx};
            end
        end

        function icon = getIconImpl(~)
            % Define a string as the icon for the System block in Simulink.
            icon = {'GPIO_IN'};
        end
    end



    methods (Static, Access = private)
        % -----------------------------------------------------------------
        % loc_castOutput  Cast scalar x to the user-selected output type.
        % Called from stepImpl in both simulation and codegen branches.
        % -----------------------------------------------------------------
        function y = loc_castOutput(x, dataType)
            switch dataType
                case 'Double',         y = double(x);
                case 'Single',         y = single(x);
                case 'INT8',           y = int8(x);
                case 'Unsigned INT8',  y = uint8(x);
                case 'INT16',          y = int16(x);
                case 'Unsigned INT16', y = uint16(x);
                case 'INT32',          y = int32(x);
                case 'Unsigned INT32', y = uint32(x);
                otherwise,             y = uint16(x);
            end
        end
    end

    methods (Static)
        function name = getDescriptiveName()
            name = 'GPIO_IN';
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
                addIncludeFiles(buildInfo, 'MW_GPIOIN.h', includeDir);
                addSourceFiles(buildInfo, 'MW_GPIOIN.c', srcDir);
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
