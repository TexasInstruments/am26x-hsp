classdef CHAR < matlab.System & ...
        coder.ExternalDependency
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



    end

    properties (Nontunable)
        % Public, non-tunable properties.




    end

    properties (Access = private)
        % Pre-computed constants.

        %DataType
        DataType;
        %DigitCount
        DigitCount;
    end

    methods
        function obj = CHAR(varargin)
            % Support name-value pair arguments when constructing the object.
            setProperties(obj,nargin,varargin{:});
        end

    end

    methods (Access=protected)
        function setupImpl(~)
            if isempty(coder.target)
                % Place simulation setup code here
            else
                % Call C-function implementing device initialization
                % coder.cinclude('source.h');
                % coder.ceval('source_init');
            end
        end

        function [y] = stepImpl(obj, u)

            if isempty(coder.target)
                % Simulation: return empty uint8 array matching declared output type
                y = uint8(zeros(0, 1));
            else
                % Call C-function implementyng device output
                %y = coder.ceval('source_output');
                coder.cinclude('MW_CHAR.h');

                % Generic: map MATLAB class name to DataType enum (0-based)
                typeKeys = {'double','single','uint32','int32','int16','uint16','int8','uint8','logical'};
                typeVals = [      0,       1,       2,      3,      4,      5,     6,     7,       8];
                idx = find(strcmp(class(u), typeKeys), 1);
                if isempty(idx)
                    obj.DataType = 0;
                else
                    obj.DataType = typeVals(idx);
                end


                InputLength = numel(u);
                a = uint8(0);
                x = uint8(zeros(1024,1));
                coder.ceval('CHAR_step1', coder.rref(u), uint8(obj.DataType), coder.ref(a), InputLength, coder.wref(x));


                y = uint8(char(x(1:a)));


            end
        end

        function releaseImpl(~)
            if isempty(coder.target)
                % Place simulation termination code here
            else
                % Call C-function implementing device termination
                %coder.ceval('source_terminate');
            end
        end



    end


    methods (Access=protected)
        %% Define output properties
        function num = getNumInputsImpl(~)
            num = 1;
        end

        function varargout = getInputNamesImpl(obj)
            index = 1;
            num = getNumInputs(obj);
            varargout = cell(1,num);
            varargout{index} = 'DataInput';
        end

        function flag = isInputSizeMutableImpl(~,~)
            flag = true;
        end

        function flag = isInputComplexityMutableImpl(~,~)
            flag = false;
        end

        function validateInputsImpl(~, ~)
            if isempty(coder.target)
                % Run input validation only in Simulation

            end
        end

        function num = getNumOutputsImpl(~)
            num = 1;
        end

        function varargout = isOutputFixedSizeImpl(~,~)
            varargout{1} = false;

        end


        function varargout = isOutputComplexImpl(~)
            varargout{1} = false;

        end


        function varargout = getOutputSizeImpl(~)
            varargout{1} = [1024, 1];
        end



        function varargout = getOutputDataTypeImpl(~)
            varargout{1} = 'uint8';

        end

        function varargout = getOutputNamesImpl(~)
            varargout{1} = 'UARTData';

        end

        function icon = getIconImpl(~)
            % Define a string as the icon for the System block in Simulink.
            icon = {'CHAR'};
        end

    end

    methods (Static, Access=protected)
        function simMode = getSimulateUsingImpl(~)
            simMode = 'Interpreted execution';
        end

        function isVisible = showSimulateUsingImpl
            isVisible = false;
        end



        function header = getHeaderImpl()
            header = matlab.system.display.Header(...s
                'Title','CHAR',...
                'Text', sprintf('%s\n\n%s','Used to change the data type of input to char when the input has to be printed into UART PORT'),...
                'ShowSourceLink', false);
        end
    end

    methods (Static)
        function name = getDescriptiveName()
            name = 'CHAR';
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
                addIncludeFiles(buildInfo, 'MW_CHAR.h', includeDir);
                addSourceFiles(buildInfo, 'MW_CHAR.c', srcDir);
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
