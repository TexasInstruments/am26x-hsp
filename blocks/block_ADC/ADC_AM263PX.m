
classdef ADC_AM263PX < matlab.System & ...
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
        % Public, tunable properties.

        % SOCx acquisition Window
        SOCx_acquisition_Window uint32=16;
        % PPB Calibration Offset
        PPB_Calibration_Offset=0
        % PPB Reference Offset
        PPB_Reference_Offset=0
        %PPB High Trip Limit
        PPB_High_Trip_Limit=0
        %PPB Low Trip Limit
        PPB_Low_Trip_Limit=0



    end

    properties (Nontunable)
        % Public, non-tunable properties.

        %Sample Time
        SampleTime = 0.001;
        %ADC Module
        ADCModule = 'ADC0';
        %Prescaler
        Prescaler = '1.0';
        % ADC Resolution Mode
        ResolutionMode = 'Twelve bit conversion';
        % ADC Signal Mode
        SignalMode = 'Sample on single pin with VREFLO';
        %SOC trigger number
        SOCTriggerNo = 'SOC0';
        %SOCx trigger source
        SOCxTriggerSource = 'Software Source';
        %ADCINT will trigger SOCx
        INTWillTriggerSOCx = 'No ADCINT Trigger';
        %Data type
        DataType = 'Double';
        % Post Interrupt at EOC trigger
        PostInterruptAtEOCTrigger (1, 1) logical = false
        % Interrupt selection
        InterruptSelection = 'ADC Interrupt Number 1';
        % Interrupt Source
        InterruptSOCSource = 'SOC0';
        % Enable ADC Converter
        ADCEnableConverter (1, 1) logical = false
        % ADCINT1 continousmode
        ADCINT1CONTINOUSMODE (1, 1) logical = false
        % ADCINT2 continousmode
        ADCINT2CONTINOUSMODE (1, 1) logical = false
        %ADCINT3 continousmode
        ADCINT3CONTINOUSMODE (1, 1) logical = false
        %ADCINT4 continousmode
        ADCINT4CONTINOUSMODE (1, 1) logical = false
        % Conversion Channels
        Channels = 'Channel 0';
        % Conversion Channels
        Channels1 ='Channels 0 and 1';
        % ADC SOC Priority
        SOCPriority  = 'All Round Robin';
        % ADC Pulse Mode
        PulseMode = 'Pulse generation at End of Acquisition Window';
        % ADC Event TRIP HIGH
        ADCEventTripHigh (1, 1) logical = false
        % ADC Event TRIP LOW
        ADCEventTripLow (1,1) logical= false
        %ADC Event Zero Crossing
        ADCEventZeroCrossing (1,1)logical= false
        % ADC Enable Interrupt Event TRIP HIGH
        ADCEnableInterruptEventTripHigh (1, 1) logical = false
        % ADC Enable Interrupt Event TRIP LOW
        ADCEnableInterruptEventTripLow (1,1) logical= false
        %ADC Enable Interrupt Event Zero Crossing
        ADCEnableInterruptEventZeroCrossing (1,1)logical= false
        %  Enable interupt
        ADCEnableInterrupt (1,1) logical=false

        % PPB Block
        PPBBlock = 'PPB Block 1';
        % PPB SOC/EOC Number
        PPBSocEocNO = 'SOC0'
        % PPB Enable Two's complement
        PPBEnableTwoComplement (1,1) logical = false
        % PPB Enable PPB Event CBC Clear
        PPBEnablePPBEventCBCClear (1,1) logical = false
        %PPB Enable Event : ADC Event Trip High
        Enable_Event_ADC_Trip_High(1,1) logical = false
        %PPB Enable Event : ADC Event Trip Low
        Enable_Event_ADC_Trip_Low(1,1) logical = false
        %PPB Enable Event : ADC Event Zero Crossing
        Enable_Event_ADC_Zero_Crossing(1,1) logical = false
        %PPB Enable Interrupt Event : ADC Event Trip High
        Enable_Interrupt_Event_ADC_Trip_High(1,1) logical = false
        %PPB Enable Interrupt Event : ADC Event Trip Low
        Enable_Interrupt_Event_ADC_Trip_Low(1,1) logical = false
        %PPB Enable Interrupt Event : ADC Event Zero Crossing
        Enable_Interrupt_Event_ADC_Zero_Crossing(1,1) logical = false

        % Burst Mode Trigger Signal
        BurstModeTrigger = 'Software Source';
        % Burst Size
        BurstSize = '1 SOC long';
        % Enable Burst Mode
        ADCEnableBurstMode (1,1) logical = false

    end

    properties (Access = private)
        % Pre-computed constants.
        ConfigBaseAddr=0;
        ResultBaseAddr=0;
        Delay=0;
    end

    properties(Constant,Hidden)
        ADCModuleSet = matlab.system.StringSet({'ADC0', 'ADC1', 'ADC2', 'ADC3', 'ADC4'});
        PrescalerSet = matlab.system.StringSet({'1.0', '2.0', '2.5', '3.0', '3.5', '4.0', '4.5', '5', '5.5', '6.0', '6.5', '7.0', '7.5', '8.0', '8.5'});
        ResolutionModeSet = matlab.system.StringSet({'Twelve bit conversion'});
        SignalModeSet = matlab.system.StringSet({'Sample on single pin with VREFLO', 'Sample on pair of pins'});
        SOCTriggerNoSet = matlab.system.StringSet({'SOC0', 'SOC1', 'SOC2', 'SOC3', 'SOC4', 'SOC5', 'SOC6', 'SOC7', 'SOC8', 'SOC9', 'SOC10', 'SOC11', 'SOC12', 'SOC13', 'SOC14', 'SOC15'});
        SOCxTriggerSourceSet = matlab.system.StringSet({'Software Source', 'RTI Timer0', 'RTI Timer1', 'RTI Timer2', 'RTI Timer3', 'Input XBAR Out5', 'EPWM0 SOCA', 'EPWM0 SOCB', 'EPWM1 SOCA', 'EPWM1 SOCB', 'EPWM2 SOCA', 'EPWM2 SOCB', 'EPWM3 SOCA', 'EPWM3 SOCB', 'EPWM4 SOCA', 'EPWM4 SOCB', 'EPWM5 SOCA', 'EPWM5 SOCB', 'EPWM6 SOCA', 'EPWM6 SOCB', 'EPWM7 SOCA', 'EPWM7 SOCB', 'EPWM8 SOCA', 'EPWM8 SOCB', 'EPWM9 SOCA', 'EPWM9 SOCB', 'EPWM10 SOCA', 'EPWM10 SOCB', 'EPWM11 SOCA', 'EPWM11 SOCB', 'EPWM12 SOCA', 'EPWM12 SOCB', 'EPWM13 SOCA', 'EPWM13 SOCB', 'EPWM14 SOCA', 'EPWM14 SOCB', 'EPWM15 SOCA', 'EPWM15 SOCB', 'EPWM16 SOCA', 'EPWM16 SOCB', 'EPWM17 SOCA', 'EPWM17 SOCB', 'EPWM18 SOCA', 'EPWM18 SOCB', 'EPWM19 SOCA', 'EPWM19 SOCB', 'EPWM20 SOCA', 'EPWM20 SOCB', 'EPWM21 SOCA', 'EPWM21 SOCB', 'EPWM22 SOCA', 'EPWM22 SOCB', 'EPWM23 SOCA', 'EPWM23 SOCB', 'EPWM24 SOCA', 'EPWM24 SOCB', 'EPWM25 SOCA', 'EPWM25 SOCB', 'EPWM26 SOCA','EPWM26 SOCB','EPWM27 SOCA', 'EPWM27 SOCB', 'EPWM28 SOCA', 'EPWM28 SOCB', 'EPWM29 SOCA', 'EPWM29 SOCB', 'EPWM30 SOCA', 'EPWM30 SOCB', 'EPWM31 SOCA','EPWM31 SOCB', 'ECAP0 SOCEVT', 'ECAP1 SOCEVT', 'ECAP2 SOCEVT', 'ECAP3 SOCEVT', 'ECAP4 SOCEVT', 'ECAP5 SOCEVT', 'ECAP6 SOCEVT', 'ECAP7 SOCEVT', 'ECAP8 SOCEVT', 'ECAP9 SOCEVT', 'ECAP10 SOCEVT', 'ECAP11 SOCEVT', 'ECAP12 SOCEVT', 'ECAP13 SOCEVT', 'ECAP14 SOCEVT', 'ECAP15 SOCEVT', 'RTI Timer 4', 'RTI Timer 5', 'RTI Timer 6', 'RTI Timer 7', 'Repeater 0', 'Repeater 1'});
        INTWillTriggerSOCxSet = matlab.system.StringSet({'No ADCINT Trigger', 'ADCINT1 will trigger SOC', 'ADCINT2 will trigger SOC'});
        DataTypeSet = matlab.system.StringSet({'Double', 'Single', 'INT8', 'Unsigned INT8', 'INT16', 'Unsigned INT16', 'INT32', 'Unsigned INT32'});
        InterruptSelectionSet = matlab.system.StringSet({'ADC Interrupt Number 1', 'ADC Interrupt Number 2', 'ADC Interrupt Number 3', 'ADC Interrupt Number 4'});
        ChannelsSet = matlab.system.StringSet({'Channel 0', 'Channel 1', 'Channel 2', 'Channel 3', 'Channel 4', 'Channel 5', 'Channel CAL0', 'Channel CAL1'});
        Channels1Set = matlab.system.StringSet({'Channels 0 and 1', 'Channels 1 and 0', 'Channels 2 and 3', 'Channels 3 and 2', 'Channels 4 and 5', 'Channels 5 and 4', 'Channel CAL0 CAL1'});
        SOCPrioritySet = matlab.system.StringSet({'All Round Robin', 'SOC0 High Priority', 'SOC0-SOC1 High Priority', 'SOC0-SOC2 High Priority', 'SOC0-SOC3 High Priority', 'SOC0-SOC4 High Priority', 'SOC0-SOC5 High Priority', 'SOC0-SOC6 High Priority', 'SOC0-SOC7 High Priority', 'SOC0-SOC8 High Priority', 'SOC0-SOC9 High Priority', 'SOC0-SOC10 High Priority', 'SOC0-SOC11 High Priority', 'SOC0-SOC12 High Priority', 'SOC0-SOC13 High Priority', 'SOC0-SOC14 High Priority', 'All High Priority'});
        PulseModeSet = matlab.system.StringSet({'Pulse generation at End of Acquisition Window', 'Pulse generation at End of Conversion'});
        PPBBlockSet = matlab.system.StringSet({'PPB Block 1', 'PPB Block 2', 'PPB Block 3', 'PPB Block 4'});
        PPBSocEocNOSet = matlab.system.StringSet({'SOC0', 'SOC1', 'SOC2', 'SOC3', 'SOC4', 'SOC5', 'SOC6', 'SOC7', 'SOC8', 'SOC9', 'SOC10', 'SOC11', 'SOC12', 'SOC13', 'SOC14', 'SOC15'});
        BurstModeTriggerSet = matlab.system.StringSet({'Software Source', 'RTI Timer0', 'RTI Timer1', 'RTI Timer2', 'RTI Timer3', 'Input XBAR Out5', 'EPWM0 SOCA', 'EPWM0 SOCB', 'EPWM1 SOCA', 'EPWM1 SOCB', 'EPWM2 SOCA', 'EPWM2 SOCB', 'EPWM3 SOCA', 'EPWM3 SOCB', 'EPWM4 SOCA', 'EPWM4 SOCB', 'EPWM5 SOCA', 'EPWM5 SOCB', 'EPWM6 SOCA', 'EPWM6 SOCB', 'EPWM7 SOCA', 'EPWM7 SOCB', 'EPWM8 SOCA', 'EPWM8 SOCB', 'EPWM9 SOCA', 'EPWM9 SOCB', 'EPWM10 SOCA', 'EPWM10 SOCB', 'EPWM11 SOCA', 'EPWM11 SOCB', 'EPWM12 SOCA', 'EPWM12 SOCB', 'EPWM13 SOCA', 'EPWM13 SOCB', 'EPWM14 SOCA', 'EPWM14 SOCB', 'EPWM15 SOCA', 'EPWM15 SOCB', 'EPWM16 SOCA', 'EPWM16 SOCB', 'EPWM17 SOCA', 'EPWM17 SOCB', 'EPWM18 SOCA', 'EPWM18 SOCB', 'EPWM19 SOCA', 'EPWM19 SOCB', 'EPWM20 SOCA', 'EPWM20 SOCB', 'EPWM21 SOCA', 'EPWM21 SOCB', 'EPWM22 SOCA', 'EPWM22 SOCB', 'EPWM23 SOCA', 'EPWM23 SOCB', 'EPWM24 SOCA', 'EPWM24 SOCB', 'EPWM25 SOCA', 'EPWM25 SOCB', 'EPWM26 SOCA','EPWM26 SOCB','EPWM27 SOCA', 'EPWM27 SOCB', 'EPWM28 SOCA', 'EPWM28 SOCB', 'EPWM29 SOCA', 'EPWM29 SOCB', 'EPWM30 SOCA', 'EPWM30 SOCB', 'EPWM31 SOCA','EPWM31 SOCB', 'ECAP0 SOCEVT', 'ECAP1 SOCEVT', 'ECAP2 SOCEVT', 'ECAP3 SOCEVT', 'ECAP4 SOCEVT', 'ECAP5 SOCEVT', 'ECAP6 SOCEVT', 'ECAP7 SOCEVT', 'ECAP8 SOCEVT', 'ECAP9 SOCEVT', 'ECAP10 SOCEVT', 'ECAP11 SOCEVT', 'ECAP12 SOCEVT', 'ECAP13 SOCEVT', 'ECAP14 SOCEVT', 'ECAP15 SOCEVT', 'RTI Timer 4', 'RTI Timer 5', 'RTI Timer 6', 'RTI Timer 7', 'Repeater 0', 'Repeater 1'});
        BurstSizeSet = matlab.system.StringSet({'1 SOC long', '2 SOC long', '3 SOC long', '4 SOC long', '5 SOC long', '6 SOC long', '7 SOC long', '8 SOC long', '9 SOC long', '10 SOC long', '11 SOC long', '12 SOC long', '13 SOC long', '14 SOC long', '15 SOC long', '16 SOC long'});
        InterruptSOCSourceSet = matlab.system.StringSet({'SOC0', 'SOC1', 'SOC2', 'SOC3', 'SOC4', 'SOC5', 'SOC6', 'SOC7', 'SOC8', 'SOC9', 'SOC10', 'SOC11', 'SOC12', 'SOC13', 'SOC14', 'SOC15'});
    end

    properties (Dependent, Access=protected)
        ADCModuleEnum;
        PrescalerEnum;
        ResolutionModeEnum;
        SignalModeEnum;
        SOCTriggerNoEnum;
        SOCxTriggerSourceEnum;
        INTWillTriggerSOCxEnum;
        DataTypeEnum;
        InterruptSelectionEnum;
        InterruptSOCSourceEnum;
        ChannelsEnum;
        Channels1Enum;
        SOCPriorityEnum;
        PulseModeEnum;
        PPBBlockEnum;
        PPBSocEocNOEnum;
        BurstModeTriggerEnum;
        BurstSizeEnum;
    end

    methods
        % Constructor
        function obj = ADC_AM263PX(varargin)
            % Support name-value pair arguments when constructing the object.
            setProperties(obj,nargin,varargin{:});
        end

        function ret = get.ADCModuleEnum(obj)
            switch obj.ADCModule
                case 'ADC0', ret = uint16(0);
                case 'ADC1', ret = uint16(1);
                case 'ADC2', ret = uint16(2);
                case 'ADC3', ret = uint16(3);
                case 'ADC4', ret = uint16(4);
                otherwise,   ret = uint16(0);
            end
        end

        function ret = get.PrescalerEnum(obj)
            switch obj.Prescaler
                case '1.0',  ret = uint16(0);
                case '2.0',  ret = uint16(2);
                case '2.5',  ret = uint16(3);
                case '3.0',  ret = uint16(4);
                case '3.5',  ret = uint16(5);
                case '4.0',  ret = uint16(6);
                case '4.5',  ret = uint16(7);
                case '5.0',  ret = uint16(8);
                case '5.5',  ret = uint16(9);
                case '6.0',  ret = uint16(10);
                case '6.5',  ret = uint16(11);
                case '7.0',  ret = uint16(12);
                case '7.5',  ret = uint16(13);
                case '8.0',  ret = uint16(14);
                case '8.5',  ret = uint16(15);
                otherwise,   ret = uint16(0);
            end
        end

        function ret = get.ResolutionModeEnum(obj)
            switch obj.ResolutionMode
                case 'Twelve bit conversion', ret = uint16(0);
                otherwise,                    ret = uint16(1);
            end
        end

        function ret = get.SignalModeEnum(obj)
            switch obj.SignalMode
                case 'Sample on single pin with VREFLO', ret = uint16(0);
                case 'Sample on pair of pins',           ret = uint16(1);
                otherwise,                               ret = uint16(0);
            end
        end

        function ret = get.SOCTriggerNoEnum(obj)
            keys = {'SOC0','SOC1','SOC2','SOC3','SOC4','SOC5','SOC6','SOC7',...
                'SOC8','SOC9','SOC10','SOC11','SOC12','SOC13','SOC14','SOC15'};
            vals = uint16([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]);
            idx  = find(strcmp(obj.SOCTriggerNo, keys), 1);
            if isempty(idx); ret = uint16(0); else; ret = vals(idx); end
        end

        function ret = get.SOCxTriggerSourceEnum(obj)
            % Used in simulation path only - not called during codegen
            % (codegen uses coder.const(@ADC_AM26X_triggerSourceToEnum,...) directly)
            ret = ADC_AM26X_triggerSourceToEnum(obj.SOCxTriggerSource);
        end


        function ret = get.INTWillTriggerSOCxEnum(obj)
            switch obj.INTWillTriggerSOCx
                case 'No ADCINT Trigger',          ret = uint16(0);
                case 'ADCINT1 will trigger SOC',   ret = uint16(1);
                case 'ADCINT2 will trigger SOC',   ret = uint16(2);
                otherwise,                         ret = uint16(0);
            end
        end

        function ret = get.DataTypeEnum(obj)
            switch obj.DataType
                case 'Double',         ret = uint16(0);
                case 'Single',         ret = uint16(1);
                case 'INT8',           ret = uint16(2);
                case 'Unsigned INT8',  ret = uint16(3);
                case 'INT16',          ret = uint16(4);
                case 'Unsigned INT16', ret = uint16(5);
                case 'INT32',          ret = uint16(6);
                case 'Unsigned INT32', ret = uint16(7);
                otherwise,             ret = uint16(0);
            end
        end

        function ret = get.InterruptSelectionEnum(obj)
            switch obj.InterruptSelection
                case 'ADC Interrupt Number 1', ret = uint16(0);
                case 'ADC Interrupt Number 2', ret = uint16(1);
                case 'ADC Interrupt Number 3', ret = uint16(2);
                case 'ADC Interrupt Number 4', ret = uint16(3);
                otherwise,                     ret = uint16(0);
            end
        end

        function ret = get.ChannelsEnum(obj)
            switch obj.Channels
                case 'Channel 0',    ret = uint16(0);
                case 'Channel 1',    ret = uint16(1);
                case 'Channel 2',    ret = uint16(2);
                case 'Channel 3',    ret = uint16(3);
                case 'Channel 4',    ret = uint16(4);
                case 'Channel 5',    ret = uint16(5);
                case 'Channel CAL0', ret = uint16(0);
                case 'Channel CAL1', ret = uint16(1);
                otherwise,           ret = uint16(0);
            end
        end

        function ret = get.Channels1Enum(obj)
            switch obj.Channels1
                case 'Channels 0 and 1',  ret = uint16(0);
                case 'Channels 1 and 0',  ret = uint16(1);
                case 'Channels 2 and 3',  ret = uint16(2);
                case 'Channels 3 and 2',  ret = uint16(3);
                case 'Channels 4 and 5',  ret = uint16(4);
                case 'Channels 5 and 4',  ret = uint16(5);
                case 'Channel CAL0 CAL1', ret = uint16(6);
                otherwise,                ret = uint16(0);
            end
        end

        function ret = get.SOCPriorityEnum(obj)
            switch obj.SOCPriority
                case 'All Round Robin',          ret = uint16(0);
                case 'SOC0 High Priority',        ret = uint16(1);
                case 'SOC0-SOC1 High Priority',   ret = uint16(2);
                case 'SOC0-SOC2 High Priority',   ret = uint16(3);
                case 'SOC0-SOC3 High Priority',   ret = uint16(4);
                case 'SOC0-SOC4 High Priority',   ret = uint16(5);
                case 'SOC0-SOC5 High Priority',   ret = uint16(6);
                case 'SOC0-SOC6 High Priority',   ret = uint16(7);
                case 'SOC0-SOC7 High Priority',   ret = uint16(8);
                case 'SOC0-SOC8 High Priority',   ret = uint16(9);
                case 'SOC0-SOC9 High Priority',   ret = uint16(10);
                case 'SOC0-SOC10 High Priority',  ret = uint16(11);
                case 'SOC0-SOC11 High Priority',  ret = uint16(12);
                case 'SOC0-SOC12 High Priority',  ret = uint16(13);
                case 'SOC0-SOC13 High Priority',  ret = uint16(14);
                case 'SOC0-SOC14 High Priority',  ret = uint16(15);
                case 'All High Priority',          ret = uint16(16);
                otherwise,                         ret = uint16(0);
            end
        end

        function ret = get.PulseModeEnum(obj)
            switch obj.PulseMode
                case 'Pulse generation at End of Acquisition Window', ret = uint16(0);
                case 'Pulse generation at End of Conversion',         ret = uint16(1);
                otherwise,                                            ret = uint16(0);
            end
        end

        function ret = get.PPBBlockEnum(obj)
            switch obj.PPBBlock
                case 'PPB Block 1', ret = uint16(0);
                case 'PPB Block 2', ret = uint16(1);
                case 'PPB Block 3', ret = uint16(2);
                case 'PPB Block 4', ret = uint16(3);
                otherwise,          ret = uint16(0);
            end
        end


        function ret = get.PPBSocEocNOEnum(obj)
            keys = {'SOC0','SOC1','SOC2','SOC3','SOC4','SOC5','SOC6','SOC7',...
                'SOC8','SOC9','SOC10','SOC11','SOC12','SOC13','SOC14','SOC15'};
            vals = uint16([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]);
            idx  = find(strcmp(strtrim(obj.PPBSocEocNO), keys), 1);
            if isempty(idx); ret = uint16(0); else; ret = vals(idx); end
        end

        function ret = get.BurstModeTriggerEnum(obj)
            % Used in simulation path only - not called during codegen
            % (codegen uses coder.const(@ADC_AM26X_triggerSourceToEnum,...) directly)
            ret = ADC_AM26X_triggerSourceToEnum(obj.BurstModeTrigger);
        end


        function ret = get.BurstSizeEnum(obj)
            keys = {'1 SOC long','2 SOC long','3 SOC long','4 SOC long',...
                '5 SOC long','6 SOC long','7 SOC long','8 SOC long',...
                '9 SOC long','10 SOC long','11 SOC long','12 SOC long',...
                '13 SOC long','14 SOC long','15 SOC long','16 SOC long'};
            vals = uint16([1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16]);
            idx  = find(strcmp(obj.BurstSize, keys), 1);
            if isempty(idx); ret = uint16(1); else; ret = vals(idx); end
        end

        function ret = get.InterruptSOCSourceEnum(obj)
            keys = {'SOC0','SOC1','SOC2','SOC3','SOC4','SOC5','SOC6','SOC7',...
                'SOC8','SOC9','SOC10','SOC11','SOC12','SOC13','SOC14','SOC15'};
            vals = uint16([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]);
            idx  = find(strcmp(obj.InterruptSOCSource, keys), 1);
            if isempty(idx); ret = uint16(0); else; ret = vals(idx); end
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
            header = matlab.system.display.Header(...s
                'Title','Type 3P1 ADC',...
                'Text', sprintf('%s\n%s','Configure the ADC Block to output data collected from the ADC pins on the Processor.'),...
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
                'PropertyList',  {'ADCModule','Prescaler','ResolutionMode','SOCPriority','SignalMode','SOCTriggerNo','SOCx_acquisition_Window','SOCxTriggerSource','INTWillTriggerSOCx','DataType', ...
                'ADCEnableConverter', 'PulseMode', 'PostInterruptAtEOCTrigger','InterruptSelection','InterruptSOCSource','ADCINT1CONTINOUSMODE','ADCINT2CONTINOUSMODE','ADCINT3CONTINOUSMODE','ADCINT4CONTINOUSMODE', 'SampleTime'});

            Input_Channels = matlab.system.display.SectionGroup(...
                'Title', ' Input_Channels', ...
                'PropertyList',  {'Channels','Channels1'});

            PPB_Configurations = matlab.system.display.SectionGroup(...
                'Title' , 'PPB_Configurations', ...
                'PropertyList', {'PPBBlock', 'PPBSocEocNO', 'Enable_Event_ADC_Trip_High', 'Enable_Event_ADC_Trip_Low', 'Enable_Event_ADC_Zero_Crossing', 'Enable_Interrupt_Event_ADC_Trip_High', 'Enable_Interrupt_Event_ADC_Trip_Low', 'Enable_Interrupt_Event_ADC_Zero_Crossing' ,'PPBEnableTwoComplement', 'PPBEnablePPBEventCBCClear', 'PPB_Calibration_Offset', 'PPB_Reference_Offset', 'PPB_High_Trip_Limit', 'PPB_Low_Trip_Limit'});

            Burst_Mode_Configurations = matlab.system.display.SectionGroup(...
                'Title', 'Burst_Mode_Configurations', ...
                'PropertyList', {'BurstModeTrigger', 'BurstSize', 'ADCEnableBurstMode'});


            groups = [General, Input_Channels, PPB_Configurations, Burst_Mode_Configurations];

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
            % Declare trigger source lookup as extrinsic - evaluated in
            % MATLAB at compile time, never analyzed by codegen.
            coder.extrinsic('containers.Map');
            coder.extrinsic('ADC_AM26X_triggerSourceToEnum');
            if isempty(coder.target)
                % Place simulation setup code here
            else
                % Call C-function implementing device initialization


                coder.cinclude('delay.h');
                coder.cinclude('MW_adc.h');
                switch uint16(obj.ADCModuleEnum)
                    case 0
                        obj.ConfigBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC0_U_BASE');
                    case 1
                        obj.ConfigBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC1_U_BASE');
                    case 2
                        obj.ConfigBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC2_U_BASE');
                    case 3
                        obj.ConfigBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC3_U_BASE');
                    case 4
                        obj.ConfigBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC4_U_BASE');
                    otherwise
                        obj.ConfigBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC0_U_BASE');
                end
                switch uint16(obj.ADCModuleEnum)
                    case 0
                        obj.ResultBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC0_RESULT_U_BASE');
                    case 1
                        obj.ResultBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC1_RESULT_U_BASE');
                    case 2
                        obj.ResultBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC2_RESULT_U_BASE');
                    case 3
                        obj.ResultBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC3_RESULT_U_BASE');
                    case 4
                        obj.ResultBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC4_RESULT_U_BASE');
                    otherwise
                        obj.ResultBaseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_ADC0_RESULT_U_BASE');
                end

                switch uint16(obj.PrescalerEnum)
                    case 0
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(0+2)/2);
                    case 2
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(2+2)/2);
                    case 3
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(3+2)/2);
                    case 4
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(4+2)/2);
                    case 5
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(5+2)/2);
                    case 6
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(6+2)/2);
                    case 7
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(7+2)/2);
                    case 8
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(8+2)/2);
                    case 9
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(9+2)/2);
                    case 10
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(10+2)/2);
                    case 11
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(11+2)/2);
                    case 12
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(12+2)/2);
                    case 13
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(13+2)/2);
                    case 14
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(14+2)/2);
                    case 15
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(15+2)/2);
                    otherwise
                        obj.Delay= obj.SOCx_acquisition_Window + uint32(10.5*(0+2)/2);
                end

                adc_setup_struct = struct(...
                    'base',                                         obj.ConfigBaseAddr, ...
                    'module',                                       coder.const(uint16(obj.ADCModuleEnum)), ...
                    'clkPrescale',                                  coder.const(uint16(obj.PrescalerEnum)), ...
                    'resolution',                                   coder.const(uint16(obj.ResolutionModeEnum)), ...
                    'signalMode',                                   coder.const(uint16(obj.SignalModeEnum)), ...
                    'priMode',                                      coder.const(uint16(obj.SOCPriorityEnum)), ...
                    'socNumber',                                    coder.const(uint16(obj.SOCTriggerNoEnum)), ...
                    'soc_trigger_source',                           coder.const(@ADC_AM26X_triggerSourceToEnum, obj.SOCxTriggerSource), ...
                    'channels',                                     coder.const(uint16(obj.ChannelsEnum)), ...
                    'channels1',                                    coder.const(uint16(obj.Channels1Enum)), ...
                    'sampleWindow',                                 obj.SOCx_acquisition_Window, ...
                    'interrupt_trigger',                            coder.const(uint16(obj.INTWillTriggerSOCxEnum)), ...
                    'interrupt_selectionnumber',                    coder.const(uint16(obj.InterruptSelectionEnum)), ...
                    'interrupt_soc',                                coder.const(uint16(obj.InterruptSOCSourceEnum)), ...
                    'enable_adc_continuousmode1',                   coder.const(obj.ADCINT1CONTINOUSMODE), ...
                    'enable_adc_continuousmode2',                   coder.const(obj.ADCINT2CONTINOUSMODE), ...
                    'enable_adc_continuousmode3',                   coder.const(obj.ADCINT3CONTINOUSMODE), ...
                    'enable_adc_continuousmode4',                   coder.const(obj.ADCINT4CONTINOUSMODE), ...
                    'enable_adc',                                   coder.const(obj.ADCEnableConverter), ...
                    'pulse_mode',                                   coder.const(uint16(obj.PulseModeEnum)), ...
                    'ppbBlock',                                     coder.const(uint16(obj.PPBBlockEnum)), ...
                    'ppbsocNumber',                                 coder.const(uint16(obj.PPBSocEocNOEnum)), ...
                    'calibration_offset',                           obj.PPB_Calibration_Offset, ...
                    'reference_offset',                             obj.PPB_Reference_Offset, ...
                    'high_trip_limit',                              obj.PPB_High_Trip_Limit, ...
                    'low_trip_limit',                               obj.PPB_Low_Trip_Limit, ...
                    'Enable_PPB_Two_Complement',                    coder.const(obj.PPBEnableTwoComplement), ...
                    'Enable_PPB_Event_CBC_Clear',                   coder.const(obj.PPBEnablePPBEventCBCClear), ...
                    'Enable_PPB_Event_ADC_Trip_High',               coder.const(obj.Enable_Event_ADC_Trip_High), ...
                    'Enable_PPB_Event_ADC_Trip_Low',                coder.const(obj.Enable_Event_ADC_Trip_Low), ...
                    'Enable_PPB_Event_ADC_Zero_Crossing',           coder.const(obj.Enable_Event_ADC_Zero_Crossing), ...
                    'Enable_PPB_Interrupt_Event_ADC_Trip_High',     coder.const(obj.Enable_Interrupt_Event_ADC_Trip_High), ...
                    'Enable_PPB_Interrupt_Event_ADC_Trip_Low',      coder.const(obj.Enable_Interrupt_Event_ADC_Trip_Low), ...
                    'Enable_PPB_Interrupt_Event_ADC_Zero_Crossing', coder.const(obj.Enable_Interrupt_Event_ADC_Zero_Crossing), ...
                    'burstmode_trigger',                            coder.const(@ADC_AM26X_triggerSourceToEnum, obj.BurstModeTrigger), ...
                    'burstSize',                                    coder.const(uint16(obj.BurstSizeEnum)), ...
                    'Enable_BurstMode',                             coder.const(obj.ADCEnableBurstMode), ...
                    'result_base',                                  obj.ResultBaseAddr, ...
                    'delay',                                        obj.Delay, ...
                    'Enable_Interrupt',                             coder.const(obj.PostInterruptAtEOCTrigger), ...
                    'ADC_Module',                                   coder.const(uint16(obj.ADCModuleEnum)));

                coder.cstructname(adc_setup_struct, 'ADCSetupStruct', 'extern', 'HeaderFile', 'MW_adc.h');
                coder.ceval('ADC_init', coder.ref(adc_setup_struct));

            end
        end
        function y = stepImpl(obj)
            x = uint16(0);
            if isempty(coder.target)
                % Simulation: return zero cast to the selected output data type
                y = ADC_AM263PX.loc_castOutput(x, obj.DataType);
            else
                % Code generation: read ADC result via C function
                x = coder.ceval('ADC_step', obj.ConfigBaseAddr, coder.const(uint16(obj.InterruptSelectionEnum)), ...
                    coder.const(@ADC_AM26X_triggerSourceToEnum, obj.SOCxTriggerSource), obj.ResultBaseAddr, coder.const(uint16(obj.SOCTriggerNoEnum)), ...
                    coder.const(uint16(obj.PPBBlockEnum)), obj.Delay, coder.const(uint16(obj.DataTypeEnum)), obj.PostInterruptAtEOCTrigger);
                y = ADC_AM263PX.loc_castOutput(x, obj.DataType);
            end
        end

        function releaseImpl(obj)
            if isempty(coder.target)
                % Place simulation termination code here
            else
                % Call C-function implementing device termination
                %coder.ceval('source_terminate');
                adc_release_struct = struct('base', obj.ConfigBaseAddr,  'interrupt_selectionnumber', uint16(obj.InterruptSelectionEnum));
                coder.cstructname(adc_release_struct, 'ADCReleaseStruct', 'extern', 'HeaderFile', 'MW_adc.h');
                coder.ceval('ADC_release', coder.ref(adc_release_struct));

            end
        end

        function flag = isInactivePropertyImpl(obj, propertyName)
            % Optimised: switch on propertyName for O(1) dispatch.
            intr    = obj.PostInterruptAtEOCTrigger;
            intrSel = obj.InterruptSelection;
            switch propertyName
                case 'InterruptSelection'
                    flag = ~intr;
                case 'Channels'
                    flag = ~isequal(obj.SignalMode, 'Sample on single pin with VREFLO');
                case 'Channels1'
                    flag = ~isequal(obj.SignalMode, 'Sample on pair of pins');
                case 'ADCINT1CONTINOUSMODE'
                    flag = ~intr || (intr && ~isequal(intrSel, 'ADC Interrupt Number 1'));
                case 'ADCINT2CONTINOUSMODE'
                    flag = ~intr || (intr && ~isequal(intrSel, 'ADC Interrupt Number 2'));
                case 'ADCINT3CONTINOUSMODE'
                    flag = ~intr || (intr && ~isequal(intrSel, 'ADC Interrupt Number 3'));
                case 'ADCINT4CONTINOUSMODE'
                    flag = ~intr || (intr && ~isequal(intrSel, 'ADC Interrupt Number 4'));
                case 'InterruptSOCSource'
                    flag = ~intr;
                otherwise
                    flag = false;
            end
        end
    end


    methods (Access=protected)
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
            keys   = {'Double','Single','INT8','Unsigned INT8', ...
                'INT16','Unsigned INT16','INT32','Unsigned INT32'};
            values = {'double','single','int8','uint8', ...
                'int16','uint16','int32','uint32'};
            idx = find(strcmp(obj.DataType, keys), 1);
            if isempty(idx)
                varargout{1} = 'uint16';
            else
                varargout{1} = values{idx};
            end
        end

        function icon = getIconImpl(~)
            % Define a string as the icon for the System block in Simulink.
            icon = {'ADC','Type 3P1'};
        end
        % function validatePropertiesImpl(obj)
        %   if (obj.SOCx_acquisition_Window<16)|| (obj.SOCx_acquisition_Window>512)
        %     error("Sample window should lie in the range of 16 to 512");
        %   end
        %
        % end
    end


    methods (Static, Access = private)
        % -----------------------------------------------------------------
        % loc_castOutput
        % Cast scalar x to the user-selected output data type.
        % Used in stepImpl for both simulation and codegen branches.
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
            name = 'ADC';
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
                addIncludeFiles(buildInfo, 'MW_adc.h', includeDir);
                addSourceFiles(buildInfo, 'MW_adc.c', srcDir);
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

