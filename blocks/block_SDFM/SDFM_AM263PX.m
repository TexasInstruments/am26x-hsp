
classdef SDFM_AM263PX < matlab.System & ...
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



    end

    properties (Nontunable)
        % Public, non-tunable properties.

        %Sample Time
        SampleTime=0.1;
        %SDFM Instance
        SDFM_Instance = 'SDFM0';
        %Enable Filter Channel
        Filter_Channel = 'Filter Channel 1';
        %Channel 1 SD Clock Source
        Filter1_ch1_sdclk_src = 'SD1 channel clock is the source';
        %SD Modulator Mode
        Filter1_SD_modulator_mode = 'Modulator clock is identical to data rate';
        %Enable Data Filter
        Filter1_enable_data_filter (1,1) logical = false;
        %Filter Type
        Filter1_filter_type = 'Digital filter with Sinc3 structure';
        %DOSR
        Filter1_DOSR = 256;
        %Data filter output representation
        Filter1_data_filter_output_rep = 'Filter output is in 16 bits 2 complement format';
        %Shift 32-bit filter output
        Filter1_Shift = 10;
        %Use PWM Synchronization
        Filter1_PWM_Synchronization (1,1) logical = false;
        %Enable External Reset
        Filter1_Enable_External_Reset (1,1) logical = false;
        %Source of SDSYNC Event
        Filter1_Source_SDSYNC_Event = 'SDFM sync source is PWM0 SOCA';
        %Clear wait for SYNC Flag manually
        Filter1_clear_wait_sync_flag (1,1) logical = false;
        %Use FIFO
        Filter1_Use_FIFO (1,1) logical = false;
        %SDFIFO Interrupt Level
        Filter1_SDFIFO_int_level = 'FIFO level empty';
        %Clear FIFO on SDSYNC event
        Filter1_Clear_FIFO_SDSYNC_event (1,1) logical = false;
        %Enable Comparator
        Filter1_Enable_Comparator (1,1) logical = false;
        %Filter Type
        Filter1_CompFilter_Type = 'Digital filter with Sinc3 structure';
        %COSR
        Filter1_comp_COSR = 32;
        %High level threshold 1
        Filter1_comp_highlvl_threshold1 = 32767;
        %High level threshold 2
        Filter1_comp_highlvl_threshold2 = 32767;
        %Use high threshold(Z)
        Filter1_use_high_thresholdz (1,1) logical = false;
        %High level threshold(Z)
        High_level_threshold_z = 32767;
        %Low level threshold 1
        Filter1_low_level_threshold1 = 0;
        %Low level threshold 2
        Filter1_low_level_threshold2 = 0;
        %Comparator Event1 Source Select
        Filter1_Comparator_event1_source_select = 'COMPH1 event is source';
        %Use CEVT1 Digital Filter
        Filter1_use_CEVT1_digital_filter (1,1) logical = false;
        %Initialize digital filter
        Filter1_Initialize_digital_filter_CEVT1 (1,1) logical = false;
        %CEVT1 Prescale
        Filter1_CEVT1_prescale = 0;
        %CEVT1 Threshold
        Filter1_CEVT1_threshold = 0;
        %CEVT1 Sample Window
        Filter1_CEVT1_sample_window = 0;
        %Comparator Event2 Source Select
        Filter1_Comparator_event2_source_select = 'COMPL1 event is source';
        %Use CEVT2 Digital Filter
        Filter1_use_CEVT2_digital_filter (1,1) logical = false;
        %Initialize digital filter
        Filter1_Initialize_digital_filter_CEVT2 (1,1) logical = false;
        %CEVT2 Prescale
        Filter1_CEVT2_prescale = 0;
        %CEVT2 Threshold
        Filter1_CEVT2_threshold = 0;
        %CEVT2 Sample Window
        Filter1_CEVT2_sample_window = 0;
        %Channel 2 SD Clock Source
        Filter2_ch2_sdclk_src = 'Source is respective channel clock';
        %SD Modulator Mode
        Filter2_SD_modulator_mode = 'Modulator clock is identical to data rate';
        %Enable Data Filter
        Filter2_enable_data_filter (1,1) logical = false;
        %Filter Type
        Filter2_filter_type = 'Digital filter with Sinc3 structure';
        %DOSR
        Filter2_DOSR = 256;
        %Data filter output representation
        Filter2_data_filter_output_rep = 'Filter output is in 16 bits 2 complement format';
        %Shift 32-bit filter output
        Filter2_Shift = 10;
        %Use PWM Synchronization
        Filter2_PWM_Synchronization (1,1) logical = false;
        %Enable External Reset
        Filter2_Enable_External_Reset (1,1) logical = false;
        %Source of SDSYNC Event
        Filter2_Source_SDSYNC_Event = 'SDFM sync source is PWM0 SOCA';
        %Clear wait for SYNC Flag manually
        Filter2_clear_wait_sync_flag (1,1) logical = false;
        %Use FIFO
        Filter2_Use_FIFO (1,1) logical = false;
        %SDFIFO Interrupt Level
        Filter2_SDFIFO_int_level = 'FIFO level empty';
        %Clear FIFO on SDSYNC event
        Filter2_Clear_FIFO_SDSYNC_event (1,1) logical = false;
        %Enable Comparator
        Filter2_Enable_Comparator (1,1) logical = false;
        %Filter Type
        Filter2_CompFilter_Type = 'Digital filter with Sinc3 structure';
        %COSR
        Filter2_comp_COSR = 32;
        %High level threshold 1
        Filter2_comp_highlvl_threshold1 = 32767;
        %High level threshold 2
        Filter2_comp_highlvl_threshold2 = 32767;
        %Use high threshold(Z)
        Filter2_use_high_thresholdz (1,1) logical = false;
        %High level threshold(Z)
        Filter2_High_level_threshold_z = 32767;
        %Low level threshold 1
        Filter2_low_level_threshold1 = 0;
        %Low level threshold 2
        Filter2_low_level_threshold2 = 0;
        %Comparator Event1 Source Select
        Filter2_Comparator_event1_source_select = 'COMPH1 event is source';
        %Use CEVT1 Digital Filter
        Filter2_use_CEVT1_digital_filter (1,1) logical = false;
        %Initialize digital filter
        Filter2_Initialize_digital_filter_CEVT1 (1,1) logical = false;
        %CEVT1 Prescale
        Filter2_CEVT1_prescale = 0;
        %CEVT1 Threshold
        Filter2_CEVT1_threshold = 0;
        %CEVT1 Sample Window
        Filter2_CEVT1_sample_window = 0;
        %Comparator Event2 Source Select
        Filter2_Comparator_event2_source_select = 'COMPL1 event is source';
        %Use CEVT2 Digital Filter
        Filter2_use_CEVT2_digital_filter (1,1) logical = false;
        %Initialize digital filter
        Filter2_Initialize_digital_filter_CEVT2 (1,1) logical = false;
        %CEVT2 Prescale
        Filter2_CEVT2_prescale = 0;
        %CEVT2 Threshold
        Filter2_CEVT2_threshold = 0;
        %CEVT2 Sample Window
        Filter2_CEVT2_sample_window = 0;
        %Channel 3 SD Clock Source
        Filter3_ch3_sdclk_src = 'Source is respective channel clock';
        %SD Modulator Mode
        Filter3_SD_modulator_mode = 'Modulator clock is identical to data rate';
        %Enable Data Filter
        Filter3_enable_data_filter (1,1) logical = false;
        %Filter Type
        Filter3_filter_type = 'Digital filter with Sinc3 structure';
        %DOSR
        Filter3_DOSR = 256;
        %Data filter output representation
        Filter3_data_filter_output_rep = 'Filter output is in 16 bits 2 complement format';
        %Shift 32-bit filter output
        Filter3_Shift = 10;
        %Use PWM Synchronization
        Filter3_PWM_Synchronization (1,1) logical = false;
        %Enable External Reset
        Filter3_Enable_External_Reset (1,1) logical = false;
        %Source of SDSYNC Event
        Filter3_Source_SDSYNC_Event = 'SDFM sync source is PWM0 SOCA';
        %Clear wait for SYNC Flag manually
        Filter3_clear_wait_sync_flag (1,1) logical = false;
        %Use FIFO
        Filter3_Use_FIFO (1,1) logical = false;
        %SDFIFO Interrupt Level
        Filter3_SDFIFO_int_level = 'FIFO level empty';
        %Clear FIFO on SDSYNC event
        Filter3_Clear_FIFO_SDSYNC_event (1,1) logical = false;
        %Enable Comparator
        Filter3_Enable_Comparator (1,1) logical = false;
        %Filter Type
        Filter3_CompFilter_Type = 'Digital filter with Sinc3 structure';
        %COSR
        Filter3_comp_COSR = 32;
        %High level threshold 1
        Filter3_comp_highlvl_threshold1 = 32767;
        %High level threshold 2
        Filter3_comp_highlvl_threshold2 = 32767;
        %Use high threshold(Z)
        Filter3_use_high_thresholdz (1,1) logical = false;
        %High level threshold(Z)
        Filter3_High_level_threshold_z = 32767;
        %Low level threshold 1
        Filter3_low_level_threshold1 = 0;
        %Low level threshold 2
        Filter3_low_level_threshold2 = 0;
        %Comparator Event1 Source Select
        Filter3_Comparator_event1_source_select = 'COMPH1 event is source';
        %Use CEVT1 Digital Filter
        Filter3_use_CEVT1_digital_filter (1,1) logical = false;
        %Initialize digital filter
        Filter3_Initialize_digital_filter_CEVT1 (1,1) logical = false;
        %CEVT1 Prescale
        Filter3_CEVT1_prescale = 0;
        %CEVT1 Threshold
        Filter3_CEVT1_threshold = 0;
        %CEVT1 Sample Window
        Filter3_CEVT1_sample_window = 0;
        %Comparator Event2 Source Select
        Filter3_Comparator_event2_source_select = 'COMPL1 event is source';
        %Use CEVT2 Digital Filter
        Filter3_use_CEVT2_digital_filter (1,1) logical = false;
        %Initialize digital filter
        Filter3_Initialize_digital_filter_CEVT2 (1,1) logical = false;
        %CEVT2 Prescale
        Filter3_CEVT2_prescale = 0;
        %CEVT2 Threshold
        Filter3_CEVT2_threshold = 0;
        %CEVT2 Sample Window
        Filter3_CEVT2_sample_window = 0;
        %Channel 4 SD Clock Source
        Filter4_ch4_sdclk_src = 'Source is respective channel clock';
        %SD Modulator Mode
        Filter4_SD_modulator_mode = 'Modulator clock is identical to data rate';
        %Enable Data Filter
        Filter4_enable_data_filter (1,1) logical = false;
        %Filter Type
        Filter4_filter_type = 'Digital filter with Sinc3 structure';
        %DOSR
        Filter4_DOSR = 256;
        %Data filter output representation
        Filter4_data_filter_output_rep = 'Filter output is in 16 bits 2 complement format';
        %Shift 32-bit filter output
        Filter4_Shift = 10;
        %Use PWM Synchronization
        Filter4_PWM_Synchronization (1,1) logical = false;
        %Enable External Reset
        Filter4_Enable_External_Reset (1,1) logical = false;
        %Source of SDSYNC Event
        Filter4_Source_SDSYNC_Event = 'SDFM sync source is PWM0 SOCA';
        %Clear wait for SYNC Flag manually
        Filter4_clear_wait_sync_flag (1,1) logical = false;
        %Use FIFO
        Filter4_Use_FIFO (1,1) logical = false;
        %SDFIFO Interrupt Level
        Filter4_SDFIFO_int_level = 'FIFO level empty';
        %Clear FIFO on SDSYNC event
        Filter4_Clear_FIFO_SDSYNC_event (1,1) logical = false;
        %Enable Comparator
        Filter4_Enable_Comparator (1,1) logical = false;
        %Filter Type
        Filter4_CompFilter_Type = 'Digital filter with Sinc3 structure';
        %COSR
        Filter4_comp_COSR = 32;
        %High level threshold 1
        Filter4_comp_highlvl_threshold1 = 32767;
        %High level threshold 2
        Filter4_comp_highlvl_threshold2 = 32767;
        %Use high threshold(Z)
        Filter4_use_high_thresholdz (1,1) logical = false;
        %High level threshold(Z)
        Filter4_High_level_threshold_z = 32767;
        %Low level threshold 1
        Filter4_low_level_threshold1 = 0;
        %Low level threshold 2
        Filter4_low_level_threshold2 = 0;
        %Comparator Event1 Source Select
        Filter4_Comparator_event1_source_select = 'COMPH1 event is source';
        %Use CEVT1 Digital Filter
        Filter4_use_CEVT1_digital_filter (1,1) logical = false;
        %Initialize digital filter
        Filter4_Initialize_digital_filter_CEVT1 (1,1) logical = false;
        %CEVT1 Prescale
        Filter4_CEVT1_prescale = 0;
        %CEVT1 Threshold
        Filter4_CEVT1_threshold = 0;
        %CEVT1 Sample Window
        Filter4_CEVT1_sample_window = 0;
        %Comparator Event2 Source Select
        Filter4_Comparator_event2_source_select = 'COMPL1 event is source';
        %Use CEVT2 Digital Filter
        Filter4_use_CEVT2_digital_filter (1,1) logical = false;
        %Initialize digital filter
        Filter4_Initialize_digital_filter_CEVT2 (1,1) logical = false;
        %CEVT2 Prescale
        Filter4_CEVT2_prescale = 0;
        %CEVT2 Threshold
        Filter4_CEVT2_threshold = 0;
        %CEVT2 Sample Window
        Filter4_CEVT2_sample_window = 0;

        %Interrupts

        %Use SDFM Interrupts
        Use_SDFM_Interrupts (1,1) logical = false;
        %Enable Filter 1 Modulator Clock Failure Interrupt
        Filter1_ModClock_Interrupt (1,1) logical = false;
        %Enable Filter 2 Modulator Clock Failure Interrupt
        Filter2_ModClock_Interrupt (1,1) logical = false;
        %Enable Filter 3 Modulator Clock Failure Interrupt
        Filter3_ModClock_Interrupt (1,1) logical = false;
        %Enable Filter 4 Modulator Clock Failure Interrupt
        Filter4_ModClock_Interrupt (1,1) logical = false;
        %Enable Filter 1 SDFM Data Ready Interrupt
        Filter1_SDFM_Data_Ready (1,1) logical = false;
        %Enable Filter 2 SDFM Data Ready Interrupt
        Filter2_SDFM_Data_Ready (1,1) logical = false;
        %Enable Filter 3 SDFM Data Ready Interrupt
        Filter3_SDFM_Data_Ready (1,1) logical = false;
        %Enable Filter 4 SDFM Data Ready Interrupt
        Filter4_SDFM_Data_Ready (1,1) logical = false;
        %Enable Filter 1 Comparator Event 1 Interrupt
        Filter1_Comparator_Event1_Int (1,1) logical = false;
        %Enable Filter 2 Comparator Event 1 Interrupt
        Filter2_Comparator_Event1_Int (1,1) logical = false;
        %Enable Filter 3 Comparator Event 1 Interrupt
        Filter3_Comparator_Event1_Int (1,1) logical = false;
        %Enable Filter 4 Comparator Event 1 Interrupt
        Filter4_Comparator_Event1_Int (1,1) logical = false;
        %Enable Filter 1 Comparator Event 2 Interrupt
        Filter1_Comparator_Event2_Int (1,1) logical = false;
        %Enable Filter 2 Comparator Event 2 Interrupt
        Filter2_Comparator_Event2_Int (1,1) logical = false;
        %Enable Filter 3 Comparator Event 2 Interrupt
        Filter3_Comparator_Event2_Int (1,1) logical = false;
        %Enable Filter 4 Comparator Event 2 Interrupt
        Filter4_Comparator_Event2_Int (1,1) logical = false;
        %Filter 1 FIFO Overflow Interrupt
        Filter1_FIFO_Overflow_Int (1,1) logical = false;
        %Filter 2 FIFO Overflow Interrupt
        Filter2_FIFO_Overflow_Int (1,1) logical = false;
        %Filter 3 FIFO Overflow Interrupt
        Filter3_FIFO_Overflow_Int (1,1) logical = false;
        %Filter 4 FIFO Overflow Interrupt
        Filter4_FIFO_Overflow_Int (1,1) logical = false;
        %Filter 1 SDFM FIFO Interrupt
        Filter1_SDFM_FIFO_Int (1,1) logical = false;
        %Filter 2 SDFM FIFO Interrupt
        Filter2_SDFM_FIFO_Int (1,1) logical = false;
        %Filter 3 SDFM FIFO Interrupt
        Filter3_SDFM_FIFO_Int (1,1) logical = false;
        %Filter 4 SDFM FIFO Interrupt
        Filter4_SDFM_FIFO_Int (1,1) logical = false;

        %Enable Comparator Output
        Comparator_Output (1,1) logical = false;

    end

    properties (Access = private)
        % Pre-computed constants.
        baseAddr=0;

    end

    properties(Constant,Hidden)
        SDFM_InstanceSet = matlab.system.StringSet({'SDFM0', 'SDFM1'});
        Filter_ChannelSet = matlab.system.StringSet({'Filter Channel 1', 'Filter Channel 2', 'Filter Channel 3', 'Filter Channel 4'});
        Filter1_ch1_sdclk_srcSet = matlab.system.StringSet({'SD1 channel clock is the source'});
        Filter1_SD_modulator_modeSet = matlab.system.StringSet({'Modulator clock is identical to data rate'});
        Filter1_filter_typeSet = matlab.system.StringSet({'Digital filter with sincFast structure', 'Digital filter with Sinc1 structure', 'Digital filter with Sinc2 structure', 'Digital filter with Sinc3 structure'});
        Filter1_data_filter_output_repSet = matlab.system.StringSet({'Filter output is in 32 bits 2 complement format', 'Filter output is in 16 bits 2 complement format'});
        Filter1_Source_SDSYNC_EventSet = matlab.system.StringSet({'SDFM sync source is PWM0 SOCA', 'SDFM sync source is PWM0 SOCB', 'SDFM sync source is PWM1 SOCA', 'SDFM sync source is PWM1 SOCB', 'SDFM sync source is PWM2 SOCA', 'SDFM sync source is PWM2 SOCB', 'SDFM sync source is PWM3 SOCA', 'SDFM sync source is PWM3 SOCB', 'SDFM sync source is PWM4 SOCA', 'SDFM sync source is PWM4 SOCB', 'SDFM sync source is PWM5 SOCA', 'SDFM sync source is PWM5 SOCB', 'SDFM sync source is PWM6 SOCA', 'SDFM sync source is PWM6 SOCB', 'SDFM sync source is PWM7 SOCA', 'SDFM sync source is PWM7 SOCB', 'SDFM sync source is PWM8 SOCA', 'SDFM sync source is PWM8 SOCB', 'SDFM sync source is PWM9 SOCA', 'SDFM sync source is PWM9 SOCB', 'SDFM sync source is PWM10 SOCA', 'SDFM sync source is PWM10 SOCB', 'SDFM sync source is PWM11 SOCA', 'SDFM sync source is PWM11 SOCB', 'SDFM sync source is PWM12 SOCA', 'SDFM sync source is PWM12 SOCB', 'SDFM sync source is PWM13 SOCA', 'SDFM sync source is PWM13 SOCB', 'SDFM sync source is PWM14 SOCA', 'SDFM sync source is PWM14 SOCB', 'SDFM sync source is PWM15 SOCA', 'SDFM sync source is PWM15 SOCB', 'SDFM sync source is PWM16 SOCA', 'SDFM sync source is PWM16 SOCB', 'SDFM sync source is PWM17 SOCA', 'SDFM sync source is PWM17 SOCB', 'SDFM sync source is PWM18 SOCA', 'SDFM sync source is PWM18 SOCB', 'SDFM sync source is PWM19 SOCA', 'SDFM sync source is PWM19 SOCB', 'SDFM sync source is PWM20 SOCA', 'SDFM sync source is PWM20 SOCB', 'SDFM sync source is PWM21 SOCA', 'SDFM sync source is PWM21 SOCB', 'SDFM sync source is PWM22 SOCA', 'SDFM sync source is PWM22 SOCB', 'SDFM sync source is PWM23 SOCA', 'SDFM sync source is PWM23 SOCB', 'SDFM sync source is PWM24 SOCA', 'SDFM sync source is PWM24 SOCB', 'SDFM sync source is PWM25 SOCA', 'SDFM sync source is PWM25 SOCB', 'SDFM sync source is PWM26 SOCA', 'SDFM sync source is PWM26 SOCB', 'SDFM sync source is PWM27 SOCA', 'SDFM sync source is PWM27 SOCB', 'SDFM sync source is PWM28 SOCA', 'SDFM sync source is PWM28 SOCB', 'SDFM sync source is PWM29 SOCA', 'SDFM sync source is PWM29 SOCB', 'SDFM sync source is PWM30 SOCA', 'SDFM sync source is PWM30 SOCB', 'SDFM sync source is PWM31 SOCA', 'SDFM sync source is PWM31 SOCB'});
        Filter1_SDFIFO_int_levelSet = matlab.system.StringSet({'FIFO level empty', 'Fifo level 1', 'Fifo level 2', 'Fifo level 3', 'Fifo level 4', 'Fifo level 5', 'Fifo level 6', 'Fifo level 7', 'Fifo level 8', 'Fifo level 9', 'Fifo level 10', 'Fifo level 11', 'Fifo level 12', 'Fifo level 13', 'Fifo level 14', 'Fifo level 15', 'Fifo level 16'});
        Filter1_CompFilter_TypeSet = matlab.system.StringSet({'Digital filter with sincFast structure', 'Digital filter with Sinc1 structure', 'Digital filter with Sinc2 structure', 'Digital filter with Sinc3 structure'});
        Filter1_Comparator_event1_source_selectSet = matlab.system.StringSet({'COMPH1 event is source', 'Either of COMPH1 or COMPL1 event', 'COMPH2 event is source', 'Either of COMPH2 or COMPL2 event'});
        Filter1_Comparator_event2_source_selectSet = matlab.system.StringSet({'COMPL1 event is source', 'Either of COMPH1 or COMPL1 event', 'COMPH2 event is source', 'COMPL2 event is source'});
        Filter2_ch2_sdclk_srcSet = matlab.system.StringSet({'Source is respective channel clock', 'SD1 channel clock is the source'});
        Filter2_SD_modulator_modeSet = matlab.system.StringSet({'Modulator clock is identical to data rate'});
        Filter2_filter_typeSet = matlab.system.StringSet({'Digital filter with sincFast structure', 'Digital filter with Sinc1 structure', 'Digital filter with Sinc2 structure', 'Digital filter with Sinc3 structure'});
        Filter2_data_filter_output_repSet = matlab.system.StringSet({'Filter output is in 32 bits 2 complement format', 'Filter output is in 16 bits 2 complement format'});
        Filter2_Source_SDSYNC_EventSet = matlab.system.StringSet({'SDFM sync source is PWM0 SOCA', 'SDFM sync source is PWM0 SOCB', 'SDFM sync source is PWM1 SOCA', 'SDFM sync source is PWM1 SOCB', 'SDFM sync source is PWM2 SOCA', 'SDFM sync source is PWM2 SOCB', 'SDFM sync source is PWM3 SOCA', 'SDFM sync source is PWM3 SOCB', 'SDFM sync source is PWM4 SOCA', 'SDFM sync source is PWM4 SOCB', 'SDFM sync source is PWM5 SOCA', 'SDFM sync source is PWM5 SOCB', 'SDFM sync source is PWM6 SOCA', 'SDFM sync source is PWM6 SOCB', 'SDFM sync source is PWM7 SOCA', 'SDFM sync source is PWM7 SOCB', 'SDFM sync source is PWM8 SOCA', 'SDFM sync source is PWM8 SOCB', 'SDFM sync source is PWM9 SOCA', 'SDFM sync source is PWM9 SOCB', 'SDFM sync source is PWM10 SOCA', 'SDFM sync source is PWM10 SOCB', 'SDFM sync source is PWM11 SOCA', 'SDFM sync source is PWM11 SOCB', 'SDFM sync source is PWM12 SOCA', 'SDFM sync source is PWM12 SOCB', 'SDFM sync source is PWM13 SOCA', 'SDFM sync source is PWM13 SOCB', 'SDFM sync source is PWM14 SOCA', 'SDFM sync source is PWM14 SOCB', 'SDFM sync source is PWM15 SOCA', 'SDFM sync source is PWM15 SOCB', 'SDFM sync source is PWM16 SOCA', 'SDFM sync source is PWM16 SOCB', 'SDFM sync source is PWM17 SOCA', 'SDFM sync source is PWM17 SOCB', 'SDFM sync source is PWM18 SOCA', 'SDFM sync source is PWM18 SOCB', 'SDFM sync source is PWM19 SOCA', 'SDFM sync source is PWM19 SOCB', 'SDFM sync source is PWM20 SOCA', 'SDFM sync source is PWM20 SOCB', 'SDFM sync source is PWM21 SOCA', 'SDFM sync source is PWM21 SOCB', 'SDFM sync source is PWM22 SOCA', 'SDFM sync source is PWM22 SOCB', 'SDFM sync source is PWM23 SOCA', 'SDFM sync source is PWM23 SOCB', 'SDFM sync source is PWM24 SOCA', 'SDFM sync source is PWM24 SOCB', 'SDFM sync source is PWM25 SOCA', 'SDFM sync source is PWM25 SOCB', 'SDFM sync source is PWM26 SOCA', 'SDFM sync source is PWM26 SOCB', 'SDFM sync source is PWM27 SOCA', 'SDFM sync source is PWM27 SOCB', 'SDFM sync source is PWM28 SOCA', 'SDFM sync source is PWM28 SOCB', 'SDFM sync source is PWM29 SOCA', 'SDFM sync source is PWM29 SOCB', 'SDFM sync source is PWM30 SOCA', 'SDFM sync source is PWM30 SOCB', 'SDFM sync source is PWM31 SOCA', 'SDFM sync source is PWM31 SOCB'});
        Filter2_SDFIFO_int_levelSet = matlab.system.StringSet({'FIFO level empty', 'Fifo level 1', 'Fifo level 2', 'Fifo level 3', 'Fifo level 4', 'Fifo level 5', 'Fifo level 6', 'Fifo level 7', 'Fifo level 8', 'Fifo level 9', 'Fifo level 10', 'Fifo level 11', 'Fifo level 12', 'Fifo level 13', 'Fifo level 14', 'Fifo level 15', 'Fifo level 16'});
        Filter2_CompFilter_TypeSet = matlab.system.StringSet({'Digital filter with sincFast structure', 'Digital filter with Sinc1 structure', 'Digital filter with Sinc2 structure', 'Digital filter with Sinc3 structure'});
        Filter2_Comparator_event1_source_selectSet = matlab.system.StringSet({'COMPH1 event is source', 'Either of COMPH1 or COMPL1 event', 'COMPH2 event is source', 'Either of COMPH2 or COMPL2 event'});
        Filter2_Comparator_event2_source_selectSet = matlab.system.StringSet({'COMPL1 event is source', 'Either of COMPH1 or COMPL1 event', 'COMPH2 event is source', 'COMPL2 event is source'});
        Filter3_ch3_sdclk_srcSet = matlab.system.StringSet({'Source is respective channel clock', 'SD1 channel clock is the source'});
        Filter3_SD_modulator_modeSet = matlab.system.StringSet({'Modulator clock is identical to data rate'});
        Filter3_filter_typeSet = matlab.system.StringSet({'Digital filter with sincFast structure', 'Digital filter with Sinc1 structure', 'Digital filter with Sinc2 structure', 'Digital filter with Sinc3 structure'});
        Filter3_data_filter_output_repSet = matlab.system.StringSet({'Filter output is in 32 bits 2 complement format', 'Filter output is in 16 bits 2 complement format'});
        Filter3_Source_SDSYNC_EventSet = matlab.system.StringSet({'SDFM sync source is PWM0 SOCA', 'SDFM sync source is PWM0 SOCB', 'SDFM sync source is PWM1 SOCA', 'SDFM sync source is PWM1 SOCB', 'SDFM sync source is PWM2 SOCA', 'SDFM sync source is PWM2 SOCB', 'SDFM sync source is PWM3 SOCA', 'SDFM sync source is PWM3 SOCB', 'SDFM sync source is PWM4 SOCA', 'SDFM sync source is PWM4 SOCB', 'SDFM sync source is PWM5 SOCA', 'SDFM sync source is PWM5 SOCB', 'SDFM sync source is PWM6 SOCA', 'SDFM sync source is PWM6 SOCB', 'SDFM sync source is PWM7 SOCA', 'SDFM sync source is PWM7 SOCB', 'SDFM sync source is PWM8 SOCA', 'SDFM sync source is PWM8 SOCB', 'SDFM sync source is PWM9 SOCA', 'SDFM sync source is PWM9 SOCB', 'SDFM sync source is PWM10 SOCA', 'SDFM sync source is PWM10 SOCB', 'SDFM sync source is PWM11 SOCA', 'SDFM sync source is PWM11 SOCB', 'SDFM sync source is PWM12 SOCA', 'SDFM sync source is PWM12 SOCB', 'SDFM sync source is PWM13 SOCA', 'SDFM sync source is PWM13 SOCB', 'SDFM sync source is PWM14 SOCA', 'SDFM sync source is PWM14 SOCB', 'SDFM sync source is PWM15 SOCA', 'SDFM sync source is PWM15 SOCB', 'SDFM sync source is PWM16 SOCA', 'SDFM sync source is PWM16 SOCB', 'SDFM sync source is PWM17 SOCA', 'SDFM sync source is PWM17 SOCB', 'SDFM sync source is PWM18 SOCA', 'SDFM sync source is PWM18 SOCB', 'SDFM sync source is PWM19 SOCA', 'SDFM sync source is PWM19 SOCB', 'SDFM sync source is PWM20 SOCA', 'SDFM sync source is PWM20 SOCB', 'SDFM sync source is PWM21 SOCA', 'SDFM sync source is PWM21 SOCB', 'SDFM sync source is PWM22 SOCA', 'SDFM sync source is PWM22 SOCB', 'SDFM sync source is PWM23 SOCA', 'SDFM sync source is PWM23 SOCB', 'SDFM sync source is PWM24 SOCA', 'SDFM sync source is PWM24 SOCB', 'SDFM sync source is PWM25 SOCA', 'SDFM sync source is PWM25 SOCB', 'SDFM sync source is PWM26 SOCA', 'SDFM sync source is PWM26 SOCB', 'SDFM sync source is PWM27 SOCA', 'SDFM sync source is PWM27 SOCB', 'SDFM sync source is PWM28 SOCA', 'SDFM sync source is PWM28 SOCB', 'SDFM sync source is PWM29 SOCA', 'SDFM sync source is PWM29 SOCB', 'SDFM sync source is PWM30 SOCA', 'SDFM sync source is PWM30 SOCB', 'SDFM sync source is PWM31 SOCA', 'SDFM sync source is PWM31 SOCB'});
        Filter3_SDFIFO_int_levelSet = matlab.system.StringSet({'FIFO level empty', 'Fifo level 1', 'Fifo level 2', 'Fifo level 3', 'Fifo level 4', 'Fifo level 5', 'Fifo level 6', 'Fifo level 7', 'Fifo level 8', 'Fifo level 9', 'Fifo level 10', 'Fifo level 11', 'Fifo level 12', 'Fifo level 13', 'Fifo level 14', 'Fifo level 15', 'Fifo level 16'});
        Filter3_CompFilter_TypeSet = matlab.system.StringSet({'Digital filter with sincFast structure', 'Digital filter with Sinc1 structure', 'Digital filter with Sinc2 structure', 'Digital filter with Sinc3 structure'});
        Filter3_Comparator_event1_source_selectSet = matlab.system.StringSet({'COMPH1 event is source', 'Either of COMPH1 or COMPL1 event', 'COMPH2 event is source', 'Either of COMPH2 or COMPL2 event'});
        Filter3_Comparator_event2_source_selectSet = matlab.system.StringSet({'COMPL1 event is source', 'Either of COMPH1 or COMPL1 event', 'COMPH2 event is source', 'COMPL2 event is source'});
        Filter4_ch4_sdclk_srcSet = matlab.system.StringSet({'Source is respective channel clock', 'SD1 channel clock is the source'});
        Filter4_SD_modulator_modeSet = matlab.system.StringSet({'Modulator clock is identical to data rate'});
        Filter4_filter_typeSet = matlab.system.StringSet({'Digital filter with sincFast structure', 'Digital filter with Sinc1 structure', 'Digital filter with Sinc2 structure', 'Digital filter with Sinc3 structure'});
        Filter4_data_filter_output_repSet = matlab.system.StringSet({'Filter output is in 32 bits 2 complement format', 'Filter output is in 16 bits 2 complement format'});
        Filter4_Source_SDSYNC_EventSet = matlab.system.StringSet({'SDFM sync source is PWM0 SOCA', 'SDFM sync source is PWM0 SOCB', 'SDFM sync source is PWM1 SOCA', 'SDFM sync source is PWM1 SOCB', 'SDFM sync source is PWM2 SOCA', 'SDFM sync source is PWM2 SOCB', 'SDFM sync source is PWM3 SOCA', 'SDFM sync source is PWM3 SOCB', 'SDFM sync source is PWM4 SOCA', 'SDFM sync source is PWM4 SOCB', 'SDFM sync source is PWM5 SOCA', 'SDFM sync source is PWM5 SOCB', 'SDFM sync source is PWM6 SOCA', 'SDFM sync source is PWM6 SOCB', 'SDFM sync source is PWM7 SOCA', 'SDFM sync source is PWM7 SOCB', 'SDFM sync source is PWM8 SOCA', 'SDFM sync source is PWM8 SOCB', 'SDFM sync source is PWM9 SOCA', 'SDFM sync source is PWM9 SOCB', 'SDFM sync source is PWM10 SOCA', 'SDFM sync source is PWM10 SOCB', 'SDFM sync source is PWM11 SOCA', 'SDFM sync source is PWM11 SOCB', 'SDFM sync source is PWM12 SOCA', 'SDFM sync source is PWM12 SOCB', 'SDFM sync source is PWM13 SOCA', 'SDFM sync source is PWM13 SOCB', 'SDFM sync source is PWM14 SOCA', 'SDFM sync source is PWM14 SOCB', 'SDFM sync source is PWM15 SOCA', 'SDFM sync source is PWM15 SOCB', 'SDFM sync source is PWM16 SOCA', 'SDFM sync source is PWM16 SOCB', 'SDFM sync source is PWM17 SOCA', 'SDFM sync source is PWM17 SOCB', 'SDFM sync source is PWM18 SOCA', 'SDFM sync source is PWM18 SOCB', 'SDFM sync source is PWM19 SOCA', 'SDFM sync source is PWM19 SOCB', 'SDFM sync source is PWM20 SOCA', 'SDFM sync source is PWM20 SOCB', 'SDFM sync source is PWM21 SOCA', 'SDFM sync source is PWM21 SOCB', 'SDFM sync source is PWM22 SOCA', 'SDFM sync source is PWM22 SOCB', 'SDFM sync source is PWM23 SOCA', 'SDFM sync source is PWM23 SOCB', 'SDFM sync source is PWM24 SOCA', 'SDFM sync source is PWM24 SOCB', 'SDFM sync source is PWM25 SOCA', 'SDFM sync source is PWM25 SOCB', 'SDFM sync source is PWM26 SOCA', 'SDFM sync source is PWM26 SOCB', 'SDFM sync source is PWM27 SOCA', 'SDFM sync source is PWM27 SOCB', 'SDFM sync source is PWM28 SOCA', 'SDFM sync source is PWM28 SOCB', 'SDFM sync source is PWM29 SOCA', 'SDFM sync source is PWM29 SOCB', 'SDFM sync source is PWM30 SOCA', 'SDFM sync source is PWM30 SOCB', 'SDFM sync source is PWM31 SOCA', 'SDFM sync source is PWM31 SOCB'});
        Filter4_SDFIFO_int_levelSet = matlab.system.StringSet({'FIFO level empty', 'Fifo level 1', 'Fifo level 2', 'Fifo level 3', 'Fifo level 4', 'Fifo level 5', 'Fifo level 6', 'Fifo level 7', 'Fifo level 8', 'Fifo level 9', 'Fifo level 10', 'Fifo level 11', 'Fifo level 12', 'Fifo level 13', 'Fifo level 14', 'Fifo level 15', 'Fifo level 16'});
        Filter4_CompFilter_TypeSet = matlab.system.StringSet({'Digital filter with sincFast structure', 'Digital filter with Sinc1 structure', 'Digital filter with Sinc2 structure', 'Digital filter with Sinc3 structure'});
        Filter4_Comparator_event1_source_selectSet = matlab.system.StringSet({'COMPH1 event is source', 'Either of COMPH1 or COMPL1 event', 'COMPH2 event is source', 'Either of COMPH2 or COMPL2 event'});
        Filter4_Comparator_event2_source_selectSet = matlab.system.StringSet({'COMPL1 event is source', 'Either of COMPH1 or COMPL1 event', 'COMPH2 event is source', 'COMPL2 event is source'});

    end

    properties (Dependent, Access=protected)
        SDFM_InstanceEnum;
        Filter_ChannelEnum;
        Filter1_ch1_sdclk_srcEnum;
        Filter1_SD_modulator_modeEnum;
        Filter1_filter_typeEnum;
        Filter1_data_filter_output_repEnum;
        Filter1_Source_SDSYNC_EventEnum;
        Filter1_SDFIFO_int_levelEnum;
        Filter1_CompFilter_TypeEnum;
        Filter1_Comparator_event1_source_selectEnum;
        Filter1_Comparator_event2_source_selectEnum;
        Filter2_ch2_sdclk_srcEnum;
        Filter2_SD_modulator_modeEnum;
        Filter2_filter_typeEnum;
        Filter2_data_filter_output_repEnum;
        Filter2_Source_SDSYNC_EventEnum;
        Filter2_SDFIFO_int_levelEnum;
        Filter2_CompFilter_TypeEnum;
        Filter2_Comparator_event1_source_selectEnum;
        Filter2_Comparator_event2_source_selectEnum;
        Filter3_ch3_sdclk_srcEnum;
        Filter3_SD_modulator_modeEnum;
        Filter3_filter_typeEnum;
        Filter3_data_filter_output_repEnum;
        Filter3_Source_SDSYNC_EventEnum;
        Filter3_SDFIFO_int_levelEnum;
        Filter3_CompFilter_TypeEnum;
        Filter3_Comparator_event1_source_selectEnum;
        Filter3_Comparator_event2_source_selectEnum;
        Filter4_ch4_sdclk_srcEnum;
        Filter4_SD_modulator_modeEnum;
        Filter4_filter_typeEnum;
        Filter4_data_filter_output_repEnum;
        Filter4_Source_SDSYNC_EventEnum;
        Filter4_SDFIFO_int_levelEnum;
        Filter4_CompFilter_TypeEnum;
        Filter4_Comparator_event1_source_selectEnum;
        Filter4_Comparator_event2_source_selectEnum;

    end

    methods
        % Constructor
        function obj = SDFM_AM263PX(varargin)
            % Support name-value pair arguments when constructing the object.
            setProperties(obj,nargin,varargin{:});
        end

        function ret = get.Filter_ChannelEnum(obj)
            switch obj.Filter_Channel
                case 'Filter Channel 1', ret = uint16(0);
                case 'Filter Channel 2', ret = uint16(1);
                case 'Filter Channel 3', ret = uint16(2);
                case 'Filter Channel 4', ret = uint16(3);
                otherwise,               ret = uint16(0);
            end
        end

        function ret = get.SDFM_InstanceEnum(obj)
            switch obj.SDFM_Instance
                case 'SDFM0', ret = uint16(0);
                case 'SDFM1', ret = uint16(1);
                otherwise,    ret = uint16(0);
            end
        end

        function ret = get.Filter1_ch1_sdclk_srcEnum(obj)
            switch obj.Filter1_ch1_sdclk_src
                case 'SD1 channel clock is the source', ret = uint32(1);
                otherwise,                              ret = uint32(0);
            end
        end

        function ret = get.Filter1_SD_modulator_modeEnum(obj)
            switch obj.Filter1_SD_modulator_mode
                case 'Modulator clock is identical to data rate', ret = uint32(0);
                otherwise,                                        ret = uint32(1);
            end
        end

        function ret = get.Filter1_filter_typeEnum(obj)
            switch obj.Filter1_filter_type
                case 'Digital filter with sincFast structure', ret = uint32(0x00);
                case 'Digital filter with Sinc1 structure',   ret = uint32(0x10);
                case 'Digital filter with Sinc2 structure',   ret = uint32(0x20);
                case 'Digital filter with Sinc3 structure',   ret = uint32(0x30);
                otherwise,                                    ret = uint32(0x00);
            end
        end

        function ret = get.Filter1_data_filter_output_repEnum(obj)
            switch obj.Filter1_data_filter_output_rep
                case 'Filter output is in 32 bits 2 complement format', ret = uint16(1);
                case 'Filter output is in 16 bits 2 complement format', ret = uint16(0);
                otherwise,                                              ret = uint16(0);
            end
        end

        function ret = get.Filter1_Source_SDSYNC_EventEnum(obj)
            keys = SDFM_AM263PX.loc_sdsyncKeys();
            idx  = find(strcmp(obj.Filter1_Source_SDSYNC_Event, keys), 1);
            if isempty(idx); ret = uint32(0); else; ret = uint32(idx-1); end
        end

        function ret = get.Filter1_SDFIFO_int_levelEnum(obj)
            keys = {'FIFO level empty','Fifo level 1','Fifo level 2','Fifo level 3','Fifo level 4','Fifo level 5','Fifo level 6','Fifo level 7','Fifo level 8','Fifo level 9','Fifo level 10','Fifo level 11','Fifo level 12','Fifo level 13','Fifo level 14','Fifo level 15','Fifo level 16'};
            idx = find(strcmp(obj.Filter1_SDFIFO_int_level, keys), 1);
            if isempty(idx); ret = uint16(0); else; ret = uint16(idx-1); end
        end

        function ret = get.Filter1_CompFilter_TypeEnum(obj)
            switch obj.Filter1_CompFilter_Type
                case 'Digital filter with sincFast structure', ret = uint32(0x00);
                case 'Digital filter with Sinc1 structure',   ret = uint32(0x10);
                case 'Digital filter with Sinc2 structure',   ret = uint32(0x20);
                case 'Digital filter with Sinc3 structure',   ret = uint32(0x30);
                otherwise,                                    ret = uint32(0x00);
            end
        end

        function ret = get.Filter1_Comparator_event1_source_selectEnum(obj)
            switch obj.Filter1_Comparator_event1_source_select
                case 'COMPH1 event is source',            ret = uint32(0);
                case 'Either of COMPH1 or COMPL1 event',  ret = uint32(1);
                case 'COMPH2 event is source',            ret = uint32(2);
                case 'Either of COMPH2 or COMPL2 event',  ret = uint32(3);
                otherwise,                                ret = uint32(0);
            end
        end

        function ret = get.Filter1_Comparator_event2_source_selectEnum(obj)
            switch obj.Filter1_Comparator_event2_source_select
                case 'COMPL1 event is source',            ret = uint32(0);
                case 'Either of COMPH1 or COMPL1 event',  ret = uint32(1);
                case 'COMPH2 event is source',            ret = uint32(2);
                case 'COMPL2 event is source',            ret = uint32(3);
                otherwise,                                ret = uint32(0);
            end
        end

        function ret = get.Filter2_ch2_sdclk_srcEnum(obj)
            switch obj.Filter2_ch2_sdclk_src
                case 'Source is respective channel clock', ret = uint32(0);
                case 'SD2 channel clock is the source',  ret = uint32(1);
                otherwise,                                ret = uint32(0);
            end
        end

        function ret = get.Filter2_SD_modulator_modeEnum(obj)
            switch obj.Filter2_SD_modulator_mode
                case 'Modulator clock is identical to data rate', ret = uint32(0);
                otherwise,                                        ret = uint32(1);
            end
        end

        function ret = get.Filter2_filter_typeEnum(obj)
            switch obj.Filter2_filter_type
                case 'Digital filter with sincFast structure', ret = uint32(0x00);
                case 'Digital filter with Sinc1 structure',   ret = uint32(0x10);
                case 'Digital filter with Sinc2 structure',   ret = uint32(0x20);
                case 'Digital filter with Sinc3 structure',   ret = uint32(0x30);
                otherwise,                                    ret = uint32(0x00);
            end
        end

        function ret = get.Filter2_data_filter_output_repEnum(obj)
            switch obj.Filter2_data_filter_output_rep
                case 'Filter output is in 32 bits 2 complement format', ret = uint16(1);
                case 'Filter output is in 16 bits 2 complement format', ret = uint16(0);
                otherwise,                                              ret = uint16(0);
            end
        end

        function ret = get.Filter2_Source_SDSYNC_EventEnum(obj)
            keys = SDFM_AM263PX.loc_sdsyncKeys();
            idx  = find(strcmp(obj.Filter2_Source_SDSYNC_Event, keys), 1);
            if isempty(idx); ret = uint32(0); else; ret = uint32(idx-1); end
        end
        function ret = get.Filter2_SDFIFO_int_levelEnum(obj)
            keys = {'FIFO level empty','Fifo level 1','Fifo level 2','Fifo level 3','Fifo level 4','Fifo level 5','Fifo level 6','Fifo level 7','Fifo level 8','Fifo level 9','Fifo level 10','Fifo level 11','Fifo level 12','Fifo level 13','Fifo level 14','Fifo level 15','Fifo level 16'};
            idx = find(strcmp(obj.Filter2_SDFIFO_int_level, keys), 1);
            if isempty(idx); ret = uint16(0); else; ret = uint16(idx-1); end
        end

        function ret = get.Filter2_CompFilter_TypeEnum(obj)
            switch obj.Filter2_CompFilter_Type
                case 'Digital filter with sincFast structure', ret = uint32(0x00);
                case 'Digital filter with Sinc1 structure',   ret = uint32(0x10);
                case 'Digital filter with Sinc2 structure',   ret = uint32(0x20);
                case 'Digital filter with Sinc3 structure',   ret = uint32(0x30);
                otherwise,                                    ret = uint32(0x00);
            end
        end

        function ret = get.Filter2_Comparator_event1_source_selectEnum(obj)
            switch obj.Filter2_Comparator_event1_source_select
                case 'COMPH1 event is source',            ret = uint32(0);
                case 'Either of COMPH1 or COMPL1 event',  ret = uint32(1);
                case 'COMPH2 event is source',            ret = uint32(2);
                case 'Either of COMPH2 or COMPL2 event',  ret = uint32(3);
                otherwise,                                ret = uint32(0);
            end
        end

        function ret = get.Filter2_Comparator_event2_source_selectEnum(obj)
            switch obj.Filter2_Comparator_event2_source_select
                case 'COMPL1 event is source',            ret = uint32(0);
                case 'Either of COMPH1 or COMPL1 event',  ret = uint32(1);
                case 'COMPH2 event is source',            ret = uint32(2);
                case 'COMPL2 event is source',            ret = uint32(3);
                otherwise,                                ret = uint32(0);
            end
        end

        function ret = get.Filter3_ch3_sdclk_srcEnum(obj)
            switch obj.Filter3_ch3_sdclk_src
                case 'Source is respective channel clock', ret = uint32(0);
                case 'SD3 channel clock is the source',  ret = uint32(1);
                otherwise,                                ret = uint32(0);
            end
        end

        function ret = get.Filter3_SD_modulator_modeEnum(obj)
            switch obj.Filter3_SD_modulator_mode
                case 'Modulator clock is identical to data rate', ret = uint32(0);
                otherwise,                                        ret = uint32(1);
            end
        end

        function ret = get.Filter3_filter_typeEnum(obj)
            switch obj.Filter3_filter_type
                case 'Digital filter with sincFast structure', ret = uint32(0x00);
                case 'Digital filter with Sinc1 structure',   ret = uint32(0x10);
                case 'Digital filter with Sinc2 structure',   ret = uint32(0x20);
                case 'Digital filter with Sinc3 structure',   ret = uint32(0x30);
                otherwise,                                    ret = uint32(0x00);
            end
        end

        function ret = get.Filter3_data_filter_output_repEnum(obj)
            switch obj.Filter3_data_filter_output_rep
                case 'Filter output is in 32 bits 2 complement format', ret = uint16(1);
                case 'Filter output is in 16 bits 2 complement format', ret = uint16(0);
                otherwise,                                              ret = uint16(0);
            end
        end

        function ret = get.Filter3_Source_SDSYNC_EventEnum(obj)
            keys = SDFM_AM263PX.loc_sdsyncKeys();
            idx  = find(strcmp(obj.Filter3_Source_SDSYNC_Event, keys), 1);
            if isempty(idx); ret = uint32(0); else; ret = uint32(idx-1); end
        end

        function ret = get.Filter3_SDFIFO_int_levelEnum(obj)
            keys = {'FIFO level empty','Fifo level 1','Fifo level 2','Fifo level 3','Fifo level 4','Fifo level 5','Fifo level 6','Fifo level 7','Fifo level 8','Fifo level 9','Fifo level 10','Fifo level 11','Fifo level 12','Fifo level 13','Fifo level 14','Fifo level 15','Fifo level 16'};
            idx = find(strcmp(obj.Filter3_SDFIFO_int_level, keys), 1);
            if isempty(idx); ret = uint16(0); else; ret = uint16(idx-1); end
        end

        function ret = get.Filter3_CompFilter_TypeEnum(obj)
            switch obj.Filter3_CompFilter_Type
                case 'Digital filter with sincFast structure', ret = uint32(0x00);
                case 'Digital filter with Sinc1 structure',   ret = uint32(0x10);
                case 'Digital filter with Sinc2 structure',   ret = uint32(0x20);
                case 'Digital filter with Sinc3 structure',   ret = uint32(0x30);
                otherwise,                                    ret = uint32(0x00);
            end
        end

        function ret = get.Filter3_Comparator_event1_source_selectEnum(obj)
            switch obj.Filter3_Comparator_event1_source_select
                case 'COMPH1 event is source',            ret = uint32(0);
                case 'Either of COMPH1 or COMPL1 event',  ret = uint32(1);
                case 'COMPH2 event is source',            ret = uint32(2);
                case 'Either of COMPH2 or COMPL2 event',  ret = uint32(3);
                otherwise,                                ret = uint32(0);
            end
        end

        function ret = get.Filter3_Comparator_event2_source_selectEnum(obj)
            switch obj.Filter3_Comparator_event2_source_select
                case 'COMPL1 event is source',            ret = uint32(0);
                case 'Either of COMPH1 or COMPL1 event',  ret = uint32(1);
                case 'COMPH2 event is source',            ret = uint32(2);
                case 'COMPL2 event is source',            ret = uint32(3);
                otherwise,                                ret = uint32(0);
            end
        end

        function ret = get.Filter4_ch4_sdclk_srcEnum(obj)
            switch obj.Filter4_ch4_sdclk_src
                case 'Source is respective channel clock', ret = uint32(0);
                case 'SD4 channel clock is the source',  ret = uint32(1);
                otherwise,                                ret = uint32(0);
            end
        end

        function ret = get.Filter4_SD_modulator_modeEnum(obj)
            switch obj.Filter4_SD_modulator_mode
                case 'Modulator clock is identical to data rate', ret = uint32(0);
                otherwise,                                        ret = uint32(1);
            end
        end

        function ret = get.Filter4_filter_typeEnum(obj)
            switch obj.Filter4_filter_type
                case 'Digital filter with sincFast structure', ret = uint32(0x00);
                case 'Digital filter with Sinc1 structure',   ret = uint32(0x10);
                case 'Digital filter with Sinc2 structure',   ret = uint32(0x20);
                case 'Digital filter with Sinc3 structure',   ret = uint32(0x30);
                otherwise,                                    ret = uint32(0x00);
            end
        end

        function ret = get.Filter4_data_filter_output_repEnum(obj)
            switch obj.Filter4_data_filter_output_rep
                case 'Filter output is in 32 bits 2 complement format', ret = uint16(1);
                case 'Filter output is in 16 bits 2 complement format', ret = uint16(0);
                otherwise,                                              ret = uint16(0);
            end
        end

        function ret = get.Filter4_Source_SDSYNC_EventEnum(obj)
            keys = SDFM_AM263PX.loc_sdsyncKeys();
            idx  = find(strcmp(obj.Filter4_Source_SDSYNC_Event, keys), 1);
            if isempty(idx); ret = uint32(0); else; ret = uint32(idx-1); end
        end

        function ret = get.Filter4_SDFIFO_int_levelEnum(obj)
            keys = {'FIFO level empty','Fifo level 1','Fifo level 2','Fifo level 3','Fifo level 4','Fifo level 5','Fifo level 6','Fifo level 7','Fifo level 8','Fifo level 9','Fifo level 10','Fifo level 11','Fifo level 12','Fifo level 13','Fifo level 14','Fifo level 15','Fifo level 16'};
            idx = find(strcmp(obj.Filter4_SDFIFO_int_level, keys), 1);
            if isempty(idx); ret = uint16(0); else; ret = uint16(idx-1); end
        end

        function ret = get.Filter4_CompFilter_TypeEnum(obj)
            switch obj.Filter4_CompFilter_Type
                case 'Digital filter with sincFast structure', ret = uint32(0x00);
                case 'Digital filter with Sinc1 structure',   ret = uint32(0x10);
                case 'Digital filter with Sinc2 structure',   ret = uint32(0x20);
                case 'Digital filter with Sinc3 structure',   ret = uint32(0x30);
                otherwise,                                    ret = uint32(0x00);
            end
        end

        function ret = get.Filter4_Comparator_event1_source_selectEnum(obj)
            switch obj.Filter4_Comparator_event1_source_select
                case 'COMPH1 event is source',            ret = uint32(0);
                case 'Either of COMPH1 or COMPL1 event',  ret = uint32(1);
                case 'COMPH2 event is source',            ret = uint32(2);
                case 'Either of COMPH2 or COMPL2 event',  ret = uint32(3);
                otherwise,                                ret = uint32(0);
            end
        end

        function ret = get.Filter4_Comparator_event2_source_selectEnum(obj)
            switch obj.Filter4_Comparator_event2_source_select
                case 'COMPL1 event is source',            ret = uint32(0);
                case 'Either of COMPH1 or COMPL1 event',  ret = uint32(1);
                case 'COMPH2 event is source',            ret = uint32(2);
                case 'COMPL2 event is source',            ret = uint32(3);
                otherwise,                                ret = uint32(0);
            end
        end


        function set.SampleTime(obj, newTime)
            if ~isnumeric(newTime) || ~isreal(newTime) || (numel(newTime) ~= 1 && numel(newTime) ~= 2)
                error('source:build:InvalidSampleTime', 'Sample time must be a real scalar or a 2-element array.');
            end
            obj.SampleTime = newTime;
        end

    end

    methods (Static, Access = protected)

        function header = getHeaderImpl()
            header = matlab.system.display.Header(...
                'Title','Type 2.1 SDFM',...
                'Text', sprintf('%s\n%s','Configure the SDFM Block to output data collected.'),...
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
                'PropertyList',  {'SDFM_Instance', 'Filter_Channel', 'Filter1_ch1_sdclk_src', 'Filter1_SD_modulator_mode', 'Filter2_ch2_sdclk_src', 'Filter2_SD_modulator_mode', 'Filter3_ch3_sdclk_src', 'Filter3_SD_modulator_mode', 'Filter4_ch4_sdclk_src', 'Filter4_SD_modulator_mode', 'Comparator_Output', 'SampleTime'});

            Data_Filter = matlab.system.display.SectionGroup(...
                'Title', 'Data Filter', ...
                'PropertyList',  {'Filter1_enable_data_filter','Filter1_filter_type', 'Filter1_DOSR', 'Filter1_data_filter_output_rep', 'Filter1_Shift', 'Filter1_PWM_Synchronization', 'Filter1_Enable_External_Reset','Filter1_Source_SDSYNC_Event', 'Filter1_clear_wait_sync_flag', 'Filter1_Use_FIFO', 'Filter1_SDFIFO_int_level', 'Filter1_Clear_FIFO_SDSYNC_event', ...
                'Filter2_enable_data_filter', 'Filter2_filter_type', 'Filter2_DOSR', 'Filter2_data_filter_output_rep', 'Filter2_Shift', 'Filter2_PWM_Synchronization', 'Filter2_Enable_External_Reset', 'Filter2_Source_SDSYNC_Event', 'Filter2_clear_wait_sync_flag', 'Filter2_Use_FIFO', 'Filter2_SDFIFO_int_level', 'Filter2_Clear_FIFO_SDSYNC_event', ...
                'Filter3_enable_data_filter', 'Filter3_filter_type', 'Filter3_DOSR', 'Filter3_data_filter_output_rep', 'Filter3_Shift','Filter3_PWM_Synchronization', 'Filter3_Enable_External_Reset', 'Filter3_Source_SDSYNC_Event', 'Filter3_clear_wait_sync_flag', 'Filter3_Use_FIFO', 'Filter3_SDFIFO_int_level', 'Filter3_Clear_FIFO_SDSYNC_event', ...
                'Filter4_enable_data_filter', 'Filter4_filter_type', 'Filter4_DOSR', 'Filter4_data_filter_output_rep', 'Filter4_Shift', 'Filter4_PWM_Synchronization', 'Filter4_Enable_External_Reset', 'Filter4_Source_SDSYNC_Event', 'Filter4_clear_wait_sync_flag', 'Filter4_Use_FIFO', 'Filter4_SDFIFO_int_level', 'Filter4_Clear_FIFO_SDSYNC_event'});

            Comparator = matlab.system.display.SectionGroup(...
                'Title', 'Comparator Filter Settings', ...
                'PropertyList',  {'Filter1_Enable_Comparator', 'Filter1_CompFilter_Type', 'Filter1_comp_COSR', 'Filter1_comp_highlvl_threshold1', 'Filter1_comp_highlvl_threshold2', 'Filter1_use_high_thresholdz', 'High_level_threshold_z', 'Filter1_low_level_threshold1', 'Filter1_low_level_threshold2', 'Filter1_Comparator_event1_source_select', 'Filter1_use_CEVT1_digital_filter', 'Filter1_Initialize_digital_filter_CEVT1', 'Filter1_CEVT1_prescale', 'Filter1_CEVT1_threshold', 'Filter1_CEVT1_sample_window', 'Filter1_Comparator_event2_source_select', 'Filter1_use_CEVT2_digital_filter', 'Filter1_Initialize_digital_filter_CEVT2', 'Filter1_CEVT2_prescale', 'Filter1_CEVT2_threshold', 'Filter1_CEVT2_sample_window', ...
                'Filter2_Enable_Comparator', 'Filter2_CompFilter_Type', 'Filter2_comp_COSR', 'Filter2_comp_highlvl_threshold1', 'Filter2_comp_highlvl_threshold2', 'Filter2_use_high_thresholdz', 'Filter2_High_level_threshold_z', 'Filter2_low_level_threshold1', 'Filter2_low_level_threshold2', 'Filter2_Comparator_event1_source_select', 'Filter2_use_CEVT1_digital_filter', 'Filter2_Initialize_digital_filter_CEVT1', 'Filter2_CEVT1_prescale', 'Filter2_CEVT1_threshold', 'Filter2_CEVT1_sample_window', 'Filter2_Comparator_event2_source_select', 'Filter2_use_CEVT2_digital_filter', 'Filter2_Initialize_digital_filter_CEVT2', 'Filter2_CEVT2_prescale', 'Filter2_CEVT2_threshold', 'Filter2_CEVT2_sample_window', ...
                'Filter3_Enable_Comparator', 'Filter3_CompFilter_Type', 'Filter3_comp_COSR', 'Filter3_comp_highlvl_threshold1', 'Filter3_comp_highlvl_threshold2', 'Filter3_use_high_thresholdz', 'Filter3_High_level_threshold_z', 'Filter3_low_level_threshold1', 'Filter3_low_level_threshold2', 'Filter3_Comparator_event1_source_select', 'Filter3_use_CEVT1_digital_filter', 'Filter3_Initialize_digital_filter_CEVT1', 'Filter3_CEVT1_prescale', 'Filter3_CEVT1_threshold', 'Filter3_CEVT1_sample_window', 'Filter3_Comparator_event2_source_select', 'Filter3_use_CEVT2_digital_filter', 'Filter3_Initialize_digital_filter_CEVT2', 'Filter3_CEVT2_prescale', 'Filter3_CEVT2_threshold', 'Filter3_CEVT2_sample_window', ...
                'Filter4_Enable_Comparator', 'Filter4_CompFilter_Type', 'Filter4_comp_COSR', 'Filter4_comp_highlvl_threshold1', 'Filter4_comp_highlvl_threshold2', 'Filter4_use_high_thresholdz', 'Filter4_High_level_threshold_z', 'Filter4_low_level_threshold1', 'Filter4_low_level_threshold2', 'Filter4_Comparator_event1_source_select', 'Filter4_use_CEVT1_digital_filter', 'Filter4_Initialize_digital_filter_CEVT1', 'Filter4_CEVT1_prescale', 'Filter4_CEVT1_threshold', 'Filter4_CEVT1_sample_window', 'Filter4_Comparator_event2_source_select', 'Filter4_use_CEVT2_digital_filter', 'Filter4_Initialize_digital_filter_CEVT2', 'Filter4_CEVT2_prescale', 'Filter4_CEVT2_threshold', 'Filter4_CEVT2_sample_window'});

            Interrupt = matlab.system.display.SectionGroup(...
                'Title', ' Interrupt', ...
                'PropertyList',  {'Use_SDFM_Interrupts', 'Filter1_ModClock_Interrupt', 'Filter2_ModClock_Interrupt', 'Filter3_ModClock_Interrupt', 'Filter4_ModClock_Interrupt', 'Filter1_SDFM_Data_Ready', 'Filter2_SDFM_Data_Ready', 'Filter3_SDFM_Data_Ready', 'Filter4_SDFM_Data_Ready', 'Filter1_Comparator_Event1_Int', 'Filter2_Comparator_Event1_Int', 'Filter3_Comparator_Event1_Int', 'Filter4_Comparator_Event1_Int', 'Filter1_Comparator_Event2_Int', 'Filter2_Comparator_Event2_Int', 'Filter3_Comparator_Event2_Int', 'Filter4_Comparator_Event2_Int', 'Filter1_FIFO_Overflow_Int', 'Filter2_FIFO_Overflow_Int', 'Filter3_FIFO_Overflow_Int', 'Filter4_FIFO_Overflow_Int', 'Filter1_SDFM_FIFO_Int', 'Filter2_SDFM_FIFO_Int', 'Filter3_SDFM_FIFO_Int', 'Filter4_SDFM_FIFO_Int'});

            groups = [General, Data_Filter, Comparator, Interrupt];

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
            if isempty(coder.target)
                % Place simulation setup code here
            else
                % Call C-function implementing device initialization
                coder.cinclude('MW_SDFM.h');
                switch(obj.SDFM_InstanceEnum)
                    case 0
                        obj.baseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_SDFM0_U_BASE');
                    case 1
                        obj.baseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_SDFM1_U_BASE');
                    otherwise
                        obj.baseAddr = coder.opaque('uint32_T', 'CSL_CONTROLSS_SDFM0_U_BASE');
                end

                sdfm_setup_struct = struct('base', uint32(obj.baseAddr),'filter_channel', obj.Filter_ChannelEnum, 'filter1_ch1_sdclk_src', obj.Filter1_ch1_sdclk_srcEnum , 'filter1_sd_modulator_mode', obj.Filter1_SD_modulator_modeEnum, 'filter1_enable_data_filter', obj.Filter1_enable_data_filter, 'filter1_filtertype', uint16(obj.Filter1_filter_typeEnum), 'filter1_dosr', uint16(obj.Filter1_DOSR), 'filter1_data_filter_output_rep', uint16(obj.Filter1_data_filter_output_repEnum), 'filter1_shift', uint16(obj.Filter1_Shift), 'filter1_pwm_synchronization', obj.Filter1_PWM_Synchronization, 'filter1_src_sdsync_event', obj.Filter1_Source_SDSYNC_EventEnum, 'filter1_clear_wait_sync_flag_manually', obj.Filter1_clear_wait_sync_flag, 'filter1_use_fifo', obj.Filter1_Use_FIFO, 'filter1_fifo_lvl', obj.Filter1_SDFIFO_int_levelEnum, 'filter1_clearfifo_sdsync', obj.Filter1_Clear_FIFO_SDSYNC_event, 'filter1_enable_comparator', obj.Filter1_Enable_Comparator, 'filter1_comparator_filter_type', uint16(obj.Filter1_CompFilter_TypeEnum), 'filter1_comparator_osr', uint16(obj.Filter1_comp_COSR), 'filter1_comparator_highlvl_threshold1', uint32(obj.Filter1_comp_highlvl_threshold1), 'filter1_comparator_highlvl_threshold2', uint32(obj.Filter1_comp_highlvl_threshold2), 'filter1_comparator_lowlvl_threshold1', uint32(obj.Filter1_low_level_threshold1), 'filter1_comparator_lowlvl_threshold2', uint32(obj.Filter1_low_level_threshold2), 'filter1_enable_highthresholdz', obj.Filter1_use_high_thresholdz, 'filter1_highthresholdz', uint16(obj.High_level_threshold_z), 'filter1_comparator_event1_src', obj.Filter1_Comparator_event1_source_selectEnum , 'filter1_use_cevt1', obj.Filter1_use_CEVT1_digital_filter, 'filter1_initialize_cevt1', obj.Filter1_Initialize_digital_filter_CEVT1, 'filter1_cevt1_prescale', uint16(obj.Filter1_CEVT1_prescale), 'filter1_cevt1_threshold', uint16(obj.Filter1_CEVT1_threshold), 'filter1_cevt1_samplewindow', uint16(obj.Filter1_CEVT1_sample_window), 'filter1_comparator_event2_src', obj.Filter1_Comparator_event2_source_selectEnum, 'filter1_use_cevt2', obj.Filter1_use_CEVT2_digital_filter, 'filter1_initialize_cevt2', obj.Filter1_Initialize_digital_filter_CEVT2, 'filter1_cevt2_prescale', uint16(obj.Filter1_CEVT2_prescale), 'filter1_cevt2_threshold', uint16(obj.Filter1_CEVT2_threshold), 'filter1_cevt2_samplewindow', uint16(obj.Filter1_CEVT2_sample_window), 'filter2_ch2_sdclk_src', obj.Filter2_ch2_sdclk_srcEnum , 'filter2_sd_modulator_mode', obj.Filter2_SD_modulator_modeEnum, 'filter2_enable_data_filter', obj.Filter2_enable_data_filter, 'filter2_filtertype', uint16(obj.Filter2_filter_typeEnum), 'filter2_dosr', uint16(obj.Filter2_DOSR), 'filter2_data_filter_output_rep', uint16(obj.Filter2_data_filter_output_repEnum), 'filter2_shift', uint16(obj.Filter2_Shift), 'filter2_pwm_synchronization', obj.Filter2_PWM_Synchronization, 'filter2_src_sdsync_event', obj.Filter2_Source_SDSYNC_EventEnum, 'filter2_clear_wait_sync_flag_manually', obj.Filter2_clear_wait_sync_flag, 'filter2_use_fifo', obj.Filter2_Use_FIFO, 'filter2_fifo_lvl', obj.Filter2_SDFIFO_int_levelEnum, 'filter2_clearfifo_sdsync', obj.Filter2_Clear_FIFO_SDSYNC_event, 'filter2_enable_comparator', obj.Filter2_Enable_Comparator, 'filter2_comparator_filter_type', uint16(obj.Filter2_CompFilter_TypeEnum), 'filter2_comparator_osr', uint16(obj.Filter2_comp_COSR), 'filter2_comparator_highlvl_threshold1', uint32(obj.Filter2_comp_highlvl_threshold1), 'filter2_comparator_highlvl_threshold2', uint32(obj.Filter2_comp_highlvl_threshold2), 'filter2_comparator_lowlvl_threshold1', uint32(obj.Filter2_low_level_threshold1), 'filter2_comparator_lowlvl_threshold2', uint32(obj.Filter2_low_level_threshold2), 'filter2_enable_highthresholdz', obj.Filter2_use_high_thresholdz, 'filter2_highthresholdz', uint16(obj.High_level_threshold_z), 'filter2_comparator_event1_src', obj.Filter2_Comparator_event1_source_selectEnum , 'filter2_use_cevt1', obj.Filter2_use_CEVT1_digital_filter, 'filter2_initialize_cevt1', obj.Filter2_Initialize_digital_filter_CEVT1, 'filter2_cevt1_prescale', uint16(obj.Filter2_CEVT1_prescale), 'filter2_cevt1_threshold', uint16(obj.Filter2_CEVT1_threshold), 'filter2_cevt1_samplewindow', uint16(obj.Filter2_CEVT1_sample_window), 'filter2_comparator_event2_src', obj.Filter2_Comparator_event2_source_selectEnum, 'filter2_use_cevt2', obj.Filter2_use_CEVT2_digital_filter, 'filter2_initialize_cevt2', obj.Filter2_Initialize_digital_filter_CEVT2, 'filter2_cevt2_prescale', uint16(obj.Filter2_CEVT2_prescale), 'filter2_cevt2_threshold', uint16(obj.Filter2_CEVT2_threshold), 'filter2_cevt2_samplewindow', uint16(obj.Filter2_CEVT2_sample_window), 'filter3_ch3_sdclk_src', obj.Filter3_ch3_sdclk_srcEnum , 'filter3_sd_modulator_mode', obj.Filter3_SD_modulator_modeEnum, 'filter3_enable_data_filter', obj.Filter3_enable_data_filter, 'filter3_filtertype', uint16(obj.Filter3_filter_typeEnum), 'filter3_dosr', uint16(obj.Filter3_DOSR), 'filter3_data_filter_output_rep', uint16(obj.Filter3_data_filter_output_repEnum), 'filter3_shift', uint16(obj.Filter3_Shift), 'filter3_pwm_synchronization', obj.Filter3_PWM_Synchronization, 'filter3_src_sdsync_event', obj.Filter3_Source_SDSYNC_EventEnum, 'filter3_clear_wait_sync_flag_manually', obj.Filter3_clear_wait_sync_flag, 'filter3_use_fifo', obj.Filter3_Use_FIFO, 'filter3_fifo_lvl', obj.Filter3_SDFIFO_int_levelEnum, 'filter3_clearfifo_sdsync', obj.Filter3_Clear_FIFO_SDSYNC_event, 'filter3_enable_comparator', obj.Filter3_Enable_Comparator, 'filter3_comparator_filter_type', uint16(obj.Filter3_CompFilter_TypeEnum), 'filter3_comparator_osr', uint16(obj.Filter3_comp_COSR), 'filter3_comparator_highlvl_threshold1', uint32(obj.Filter3_comp_highlvl_threshold1), 'filter3_comparator_highlvl_threshold2', uint32(obj.Filter3_comp_highlvl_threshold2), 'filter3_comparator_lowlvl_threshold1', uint32(obj.Filter3_low_level_threshold1), 'filter3_comparator_lowlvl_threshold2', uint32(obj.Filter3_low_level_threshold2), 'filter3_enable_highthresholdz', obj.Filter3_use_high_thresholdz, 'filter3_highthresholdz', uint16(obj.High_level_threshold_z), 'filter3_comparator_event1_src', obj.Filter3_Comparator_event1_source_selectEnum , 'filter3_use_cevt1', obj.Filter3_use_CEVT1_digital_filter, 'filter3_initialize_cevt1', obj.Filter3_Initialize_digital_filter_CEVT1, 'filter3_cevt1_prescale', uint16(obj.Filter3_CEVT1_prescale), 'filter3_cevt1_threshold', uint16(obj.Filter3_CEVT1_threshold), 'filter3_cevt1_samplewindow', uint16(obj.Filter3_CEVT1_sample_window), 'filter3_comparator_event2_src', obj.Filter3_Comparator_event2_source_selectEnum, 'filter3_use_cevt2', obj.Filter3_use_CEVT2_digital_filter, 'filter3_initialize_cevt2', obj.Filter3_Initialize_digital_filter_CEVT2, 'filter3_cevt2_prescale', uint16(obj.Filter3_CEVT2_prescale), 'filter3_cevt2_threshold', uint16(obj.Filter3_CEVT2_threshold), 'filter3_cevt2_samplewindow', uint16(obj.Filter3_CEVT2_sample_window), 'filter4_ch4_sdclk_src', obj.Filter4_ch4_sdclk_srcEnum , 'filter4_sd_modulator_mode', obj.Filter4_SD_modulator_modeEnum, 'filter4_enable_data_filter', obj.Filter4_enable_data_filter, 'filter4_filtertype', uint16(obj.Filter4_filter_typeEnum), 'filter4_dosr', uint16(obj.Filter4_DOSR), 'filter4_data_filter_output_rep', uint16(obj.Filter4_data_filter_output_repEnum), 'filter4_shift', uint16(obj.Filter4_Shift), 'filter4_pwm_synchronization', obj.Filter4_PWM_Synchronization, 'filter4_src_sdsync_event', obj.Filter4_Source_SDSYNC_EventEnum, 'filter4_clear_wait_sync_flag_manually', obj.Filter4_clear_wait_sync_flag, 'filter4_use_fifo', obj.Filter4_Use_FIFO, 'filter4_fifo_lvl', obj.Filter4_SDFIFO_int_levelEnum, 'filter4_clearfifo_sdsync', obj.Filter4_Clear_FIFO_SDSYNC_event, 'filter4_enable_comparator', obj.Filter4_Enable_Comparator, 'filter4_comparator_filter_type', uint16(obj.Filter4_CompFilter_TypeEnum), 'filter4_comparator_osr', uint16(obj.Filter4_comp_COSR), 'filter4_comparator_highlvl_threshold1', uint32(obj.Filter4_comp_highlvl_threshold1), 'filter4_comparator_highlvl_threshold2', uint32(obj.Filter4_comp_highlvl_threshold2), 'filter4_comparator_lowlvl_threshold1', uint32(obj.Filter4_low_level_threshold1), 'filter4_comparator_lowlvl_threshold2', uint32(obj.Filter4_low_level_threshold2), 'filter4_enable_highthresholdz', obj.Filter4_use_high_thresholdz, 'filter4_highthresholdz', uint16(obj.High_level_threshold_z), 'filter4_comparator_event1_src', obj.Filter4_Comparator_event1_source_selectEnum , 'filter4_use_cevt1', obj.Filter4_use_CEVT1_digital_filter, 'filter4_initialize_cevt1', obj.Filter4_Initialize_digital_filter_CEVT1, 'filter4_cevt1_prescale', uint16(obj.Filter4_CEVT1_prescale), 'filter4_cevt1_threshold', uint16(obj.Filter4_CEVT1_threshold), 'filter4_cevt1_samplewindow', uint16(obj.Filter4_CEVT1_sample_window), 'filter4_comparator_event2_src', obj.Filter4_Comparator_event2_source_selectEnum, 'filter4_use_cevt2', obj.Filter4_use_CEVT2_digital_filter, 'filter4_initialize_cevt2', obj.Filter4_Initialize_digital_filter_CEVT2, 'filter4_cevt2_prescale', uint16(obj.Filter4_CEVT2_prescale), 'filter4_cevt2_threshold', uint16(obj.Filter4_CEVT2_threshold), 'filter4_cevt2_samplewindow', uint16(obj.Filter4_CEVT2_sample_window), 'use_interrupts', obj.Use_SDFM_Interrupts, 'filter1_modulator_clk_failure_int', obj.Filter1_ModClock_Interrupt, 'filter2_modulator_clk_failure_int', obj.Filter2_ModClock_Interrupt, 'filter3_modulator_clk_failure_int', obj.Filter3_ModClock_Interrupt, 'filter4_modulator_clk_failure_int', obj.Filter4_ModClock_Interrupt, 'filter1_comparator_event1_int', obj.Filter1_Comparator_Event1_Int, 'filter2_comparator_event1_int', obj.Filter2_Comparator_Event1_Int, 'filter3_comparator_event1_int', obj.Filter3_Comparator_Event1_Int, 'filter4_comparator_event1_int', obj.Filter4_Comparator_Event1_Int, 'filter1_comparator_event2_int', obj.Filter1_Comparator_Event2_Int, 'filter2_comparator_event2_int', obj.Filter2_Comparator_Event2_Int, 'filter3_comparator_event2_int', obj.Filter3_Comparator_Event2_Int, 'filter4_comparator_event2_int', obj.Filter4_Comparator_Event2_Int, 'filter1_fifo_overflow_int', obj.Filter1_FIFO_Overflow_Int, 'filter2_fifo_overflow_int', obj.Filter2_FIFO_Overflow_Int, 'filter3_fifo_overflow_int', obj.Filter3_FIFO_Overflow_Int, 'filter4_fifo_overflow_int', obj.Filter4_FIFO_Overflow_Int, 'filter1_data_ack_int', obj.Filter1_SDFM_Data_Ready,'filter2_data_ack_int', obj.Filter2_SDFM_Data_Ready, 'filter3_data_ack_int', obj.Filter3_SDFM_Data_Ready, 'filter4_data_ack_int', obj.Filter4_SDFM_Data_Ready, 'filter1_sdfm_fifo_int', obj.Filter1_SDFM_FIFO_Int, 'filter2_sdfm_fifo_int', obj.Filter2_SDFM_FIFO_Int, 'filter3_sdfm_fifo_int', obj.Filter3_SDFM_FIFO_Int, 'filter4_sdfm_fifo_int', obj.Filter4_SDFM_FIFO_Int, 'filt1_enable_externalreset', obj.Filter1_Enable_External_Reset, 'filt2_enable_externalreset', obj.Filter2_Enable_External_Reset, 'filt3_enable_externalreset', obj.Filter3_Enable_External_Reset, 'filt4_enable_externalreset', obj.Filter4_Enable_External_Reset);
                coder.cstructname(sdfm_setup_struct, 'SDFMSetupStruct', 'extern', 'HeaderFile', 'MW_SDFM.h');
                coder.ceval('SDFM_setup', coder.ref(sdfm_setup_struct));


            end
        end
        function [varargout] = stepImpl(obj)
            switch obj.Filter_ChannelEnum
                case 0,  rep = obj.Filter1_data_filter_output_repEnum;
                case 1,  rep = obj.Filter2_data_filter_output_repEnum;
                case 2,  rep = obj.Filter3_data_filter_output_repEnum;
                case 3,  rep = obj.Filter4_data_filter_output_repEnum;
                otherwise, rep = 0;
            end
            if rep == 1
                y = int32(zeros(16,1));
            else
                y = int16(zeros(16,1));
            end

            if isempty(coder.target)
                index = 1;
                varargout{index} = uint8(0);
                index = index + 1;
                varargout{index} = y(1:1);
                index = index + 1;
                if (obj.Comparator_Output == true)
                    varargout{index} = uint32(0);
                    index = index + 1;
                    varargout{index} = uint16(0);
                end
            else


                x = uint8(0);
                a = uint8(0);
                b = uint32(0);
                c = uint16(0);
                sdfm_step_struct = struct('base', obj.baseAddr, 'filter_channel', obj.Filter_ChannelEnum, 'filter1_data_filter_output_rep', obj.Filter1_data_filter_output_repEnum, 'filter2_data_filter_output_rep', obj.Filter2_data_filter_output_repEnum, 'filter3_data_filter_output_rep', obj.Filter3_data_filter_output_repEnum, 'filter4_data_filter_output_rep', obj.Filter4_data_filter_output_repEnum, 'filter1_use_fifo', obj.Filter1_Use_FIFO, 'filter2_use_fifo', obj.Filter2_Use_FIFO, 'filter3_use_fifo', obj.Filter3_Use_FIFO, 'filter4_use_fifo', obj.Filter4_Use_FIFO, 'filter1_fifo_lvl', obj.Filter1_SDFIFO_int_levelEnum, 'filter2_fifo_lvl', obj.Filter2_SDFIFO_int_levelEnum, 'filter3_fifo_lvl', obj.Filter3_SDFIFO_int_levelEnum, 'filter4_fifo_lvl', obj.Filter4_SDFIFO_int_levelEnum, 'filt1_newdata_int', obj.Filter1_SDFM_Data_Ready, 'filt2_newdata_int', obj.Filter2_SDFM_Data_Ready, 'filt3_newdata_int', obj.Filter3_SDFM_Data_Ready, 'filt4_newdata_int', obj.Filter4_SDFM_Data_Ready, 'filt1_fifo_int', obj.Filter1_SDFM_FIFO_Int , 'filt2_fifo_int', obj.Filter2_SDFM_FIFO_Int , 'filt3_fifo_int', obj.Filter3_SDFM_FIFO_Int , 'filt4_fifo_int', obj.Filter4_SDFM_FIFO_Int);
                coder.cstructname(sdfm_step_struct, 'SDFMStepStruct', 'extern', 'HeaderFile', 'MW_SDFM.h');
                coder.ceval('SDFM_step', coder.ref(sdfm_step_struct), coder.ref(x), coder.wref(y), coder.ref(a), coder.wref(b), coder.wref(c));
                index = 1;
                varargout{index} = uint8(x);
                index = index + 1;
                varargout{index} = y(1:a);
                index = index + 1;
                if (obj.Comparator_Output == true)
                    varargout{index} = uint32(b);
                    index = index + 1;
                    varargout{index} = uint16(c);
                end

            end
        end

        function releaseImpl(obj)
            if isempty(coder.target)
                % Place simulation termination code here
            else
                % Call C-function implementing device termination
                %coder.ceval('source_terminate');
                coder.ceval('SDFM_disableMainInterrupt', obj.baseAddr);
                coder.ceval('SDFM_disableMainFilter', obj.baseAddr);
            end
        end

        function flag = isInactivePropertyImpl(obj, propertyName)
            % Optimised: switch on propertyName for O(1) dispatch.
            % Pre-compute channel and interrupt state once to avoid
            % repeated isequal/strcmp calls per property.
            isCh1   = isequal(obj.Filter_Channel, 'Filter Channel 1');
            isCh2   = isequal(obj.Filter_Channel, 'Filter Channel 2');
            isCh3   = isequal(obj.Filter_Channel, 'Filter Channel 3');
            isCh4   = isequal(obj.Filter_Channel, 'Filter Channel 4');
            useIntr = obj.Use_SDFM_Interrupts;

            switch propertyName
                % ---- Filter Channel 1 - basic ----
                case {'Filter1_ch1_sdclk_src','Filter1_SD_modulator_mode',...
                        'Filter1_enable_data_filter','Filter1_Enable_Comparator'}
                    flag = ~isCh1;
                    % ---- Filter Channel 1 - data filter dependent ----
                case {'Filter1_filter_type','Filter1_data_filter_output_rep',...
                        'Filter1_DOSR','Filter1_PWM_Synchronization',...
                        'Filter1_Shift','Filter1_Use_FIFO'}
                    flag = ~isCh1 || ~obj.Filter1_enable_data_filter;
                    % ---- Filter Channel 1 - PWM sync dependent ----
                case {'Filter1_Enable_External_Reset','Filter1_Source_SDSYNC_Event',...
                        'Filter1_clear_wait_sync_flag'}
                    flag = ~isCh1 || ~obj.Filter1_enable_data_filter || ~obj.Filter1_PWM_Synchronization;
                    % ---- Filter Channel 1 - FIFO dependent ----
                case {'Filter1_SDFIFO_int_level','Filter1_Clear_FIFO_SDSYNC_event'}
                    flag = ~isCh1 || ~obj.Filter1_enable_data_filter || ~obj.Filter1_Use_FIFO;
                    % ---- Filter Channel 1 - comparator dependent ----
                case {'Filter1_CompFilter_Type','Filter1_comp_COSR',...
                        'Filter1_comp_highlvl_threshold1','Filter1_comp_highlvl_threshold2',...
                        'Filter1_use_high_thresholdz','High_level_threshold_z',...
                        'Filter1_low_level_threshold1','Filter1_low_level_threshold2',...
                        'Filter1_Comparator_event1_source_select','Filter1_use_CEVT1_digital_filter',...
                        'Filter1_Comparator_event2_source_select','Filter1_use_CEVT2_digital_filter'}
                    flag = ~isCh1 || ~obj.Filter1_Enable_Comparator;
                case {'Filter1_Initialize_digital_filter_CEVT1','Filter1_CEVT1_prescale',...
                        'Filter1_CEVT1_threshold','Filter1_CEVT1_sample_window'}
                    flag = ~isCh1 || ~obj.Filter1_Enable_Comparator || ~obj.Filter1_use_CEVT1_digital_filter;
                case {'Filter1_Initialize_digital_filter_CEVT2','Filter1_CEVT2_prescale',...
                        'Filter1_CEVT2_threshold','Filter1_CEVT2_sample_window'}
                    flag = ~isCh1 || ~obj.Filter1_Enable_Comparator || ~obj.Filter1_use_CEVT2_digital_filter;
                    % ---- Filter Channel 1 - interrupt dependent ----
                case 'Filter1_ModClock_Interrupt'
                    flag = ~useIntr || ~isCh1;
                case 'Filter1_SDFM_Data_Ready'
                    flag = ~useIntr || ~isCh1 || obj.Filter1_Use_FIFO;
                case {'Filter1_Comparator_Event1_Int','Filter1_Comparator_Event2_Int'}
                    flag = ~useIntr || ~isCh1 || ~obj.Filter1_Enable_Comparator;
                case {'Filter1_FIFO_Overflow_Int','Filter1_SDFM_FIFO_Int'}
                    flag = ~useIntr || ~isCh1 || ~obj.Filter1_Use_FIFO;

                    % ---- Filter Channel 2 - basic ----
                case {'Filter2_ch2_sdclk_src','Filter2_SD_modulator_mode',...
                        'Filter2_enable_data_filter','Filter2_Enable_Comparator'}
                    flag = ~isCh2;
                case {'Filter2_filter_type','Filter2_data_filter_output_rep',...
                        'Filter2_DOSR','Filter2_PWM_Synchronization',...
                        'Filter2_Shift','Filter2_Use_FIFO'}
                    flag = ~isCh2 || ~obj.Filter2_enable_data_filter;
                case {'Filter2_Enable_External_Reset','Filter2_Source_SDSYNC_Event',...
                        'Filter2_clear_wait_sync_flag'}
                    flag = ~isCh2 || ~obj.Filter2_enable_data_filter || ~obj.Filter2_PWM_Synchronization;
                case {'Filter2_SDFIFO_int_level','Filter2_Clear_FIFO_SDSYNC_event'}
                    flag = ~isCh2 || ~obj.Filter2_enable_data_filter || ~obj.Filter2_Use_FIFO;
                case {'Filter2_CompFilter_Type','Filter2_comp_COSR',...
                        'Filter2_comp_highlvl_threshold1','Filter2_comp_highlvl_threshold2',...
                        'Filter2_use_high_thresholdz','Filter2_High_level_threshold_z',...
                        'Filter2_low_level_threshold1','Filter2_low_level_threshold2',...
                        'Filter2_Comparator_event1_source_select','Filter2_use_CEVT1_digital_filter',...
                        'Filter2_Comparator_event2_source_select','Filter2_use_CEVT2_digital_filter'}
                    flag = ~isCh2 || ~obj.Filter2_Enable_Comparator;
                case {'Filter2_Initialize_digital_filter_CEVT1','Filter2_CEVT1_prescale',...
                        'Filter2_CEVT1_threshold','Filter2_CEVT1_sample_window'}
                    flag = ~isCh2 || ~obj.Filter2_Enable_Comparator || ~obj.Filter2_use_CEVT1_digital_filter;
                case {'Filter2_Initialize_digital_filter_CEVT2','Filter2_CEVT2_prescale',...
                        'Filter2_CEVT2_threshold','Filter2_CEVT2_sample_window'}
                    flag = ~isCh2 || ~obj.Filter2_Enable_Comparator || ~obj.Filter2_use_CEVT2_digital_filter;
                case 'Filter2_ModClock_Interrupt'
                    flag = ~useIntr || ~isCh2;
                case 'Filter2_SDFM_Data_Ready'
                    flag = ~useIntr || ~isCh2 || obj.Filter2_Use_FIFO;
                case {'Filter2_Comparator_Event1_Int','Filter2_Comparator_Event2_Int'}
                    flag = ~useIntr || ~isCh2 || ~obj.Filter2_Enable_Comparator;
                case {'Filter2_FIFO_Overflow_Int','Filter2_SDFM_FIFO_Int'}
                    flag = ~useIntr || ~isCh2 || ~obj.Filter2_Use_FIFO;

                    % ---- Filter Channel 3 - basic ----
                case {'Filter3_ch3_sdclk_src','Filter3_SD_modulator_mode',...
                        'Filter3_enable_data_filter','Filter3_Enable_Comparator'}
                    flag = ~isCh3;
                case {'Filter3_filter_type','Filter3_data_filter_output_rep',...
                        'Filter3_DOSR','Filter3_PWM_Synchronization',...
                        'Filter3_Shift','Filter3_Use_FIFO'}
                    flag = ~isCh3 || ~obj.Filter3_enable_data_filter;
                case {'Filter3_Enable_External_Reset','Filter3_Source_SDSYNC_Event',...
                        'Filter3_clear_wait_sync_flag'}
                    flag = ~isCh3 || ~obj.Filter3_enable_data_filter || ~obj.Filter3_PWM_Synchronization;
                case {'Filter3_SDFIFO_int_level','Filter3_Clear_FIFO_SDSYNC_event'}
                    flag = ~isCh3 || ~obj.Filter3_enable_data_filter || ~obj.Filter3_Use_FIFO;
                case {'Filter3_CompFilter_Type','Filter3_comp_COSR',...
                        'Filter3_comp_highlvl_threshold1','Filter3_comp_highlvl_threshold2',...
                        'Filter3_use_high_thresholdz','Filter3_High_level_threshold_z',...
                        'Filter3_low_level_threshold1','Filter3_low_level_threshold2',...
                        'Filter3_Comparator_event1_source_select','Filter3_use_CEVT1_digital_filter',...
                        'Filter3_Comparator_event2_source_select','Filter3_use_CEVT2_digital_filter'}
                    flag = ~isCh3 || ~obj.Filter3_Enable_Comparator;
                case {'Filter3_Initialize_digital_filter_CEVT1','Filter3_CEVT1_prescale',...
                        'Filter3_CEVT1_threshold','Filter3_CEVT1_sample_window'}
                    flag = ~isCh3 || ~obj.Filter3_Enable_Comparator || ~obj.Filter3_use_CEVT1_digital_filter;
                case {'Filter3_Initialize_digital_filter_CEVT2','Filter3_CEVT2_prescale',...
                        'Filter3_CEVT2_threshold','Filter3_CEVT2_sample_window'}
                    flag = ~isCh3 || ~obj.Filter3_Enable_Comparator || ~obj.Filter3_use_CEVT2_digital_filter;
                case 'Filter3_ModClock_Interrupt'
                    flag = ~useIntr || ~isCh3;
                case 'Filter3_SDFM_Data_Ready'
                    flag = ~useIntr || ~isCh3 || obj.Filter3_Use_FIFO;
                case {'Filter3_Comparator_Event1_Int','Filter3_Comparator_Event2_Int'}
                    flag = ~useIntr || ~isCh3 || ~obj.Filter3_Enable_Comparator;
                case {'Filter3_FIFO_Overflow_Int','Filter3_SDFM_FIFO_Int'}
                    flag = ~useIntr || ~isCh3 || ~obj.Filter3_Use_FIFO;

                    % ---- Filter Channel 4 - basic ----
                case {'Filter4_ch4_sdclk_src','Filter4_SD_modulator_mode',...
                        'Filter4_enable_data_filter','Filter4_Enable_Comparator'}
                    flag = ~isCh4;
                case {'Filter4_filter_type','Filter4_data_filter_output_rep',...
                        'Filter4_DOSR','Filter4_PWM_Synchronization',...
                        'Filter4_Shift','Filter4_Use_FIFO'}
                    flag = ~isCh4 || ~obj.Filter4_enable_data_filter;
                case {'Filter4_Enable_External_Reset','Filter4_Source_SDSYNC_Event',...
                        'Filter4_clear_wait_sync_flag'}
                    flag = ~isCh4 || ~obj.Filter4_enable_data_filter || ~obj.Filter4_PWM_Synchronization;
                case {'Filter4_SDFIFO_int_level','Filter4_Clear_FIFO_SDSYNC_event'}
                    flag = ~isCh4 || ~obj.Filter4_enable_data_filter || ~obj.Filter4_Use_FIFO;
                case {'Filter4_CompFilter_Type','Filter4_comp_COSR',...
                        'Filter4_comp_highlvl_threshold1','Filter4_comp_highlvl_threshold2',...
                        'Filter4_use_high_thresholdz','Filter4_High_level_threshold_z',...
                        'Filter4_low_level_threshold1','Filter4_low_level_threshold2',...
                        'Filter4_Comparator_event1_source_select','Filter4_use_CEVT1_digital_filter',...
                        'Filter4_Comparator_event2_source_select','Filter4_use_CEVT2_digital_filter'}
                    flag = ~isCh4 || ~obj.Filter4_Enable_Comparator;
                case {'Filter4_Initialize_digital_filter_CEVT1','Filter4_CEVT1_prescale',...
                        'Filter4_CEVT1_threshold','Filter4_CEVT1_sample_window'}
                    flag = ~isCh4 || ~obj.Filter4_Enable_Comparator || ~obj.Filter4_use_CEVT1_digital_filter;
                case {'Filter4_Initialize_digital_filter_CEVT2','Filter4_CEVT2_prescale',...
                        'Filter4_CEVT2_threshold','Filter4_CEVT2_sample_window'}
                    flag = ~isCh4 || ~obj.Filter4_Enable_Comparator || ~obj.Filter4_use_CEVT2_digital_filter;
                case 'Filter4_ModClock_Interrupt'
                    flag = ~useIntr || ~isCh4;
                case 'Filter4_SDFM_Data_Ready'
                    flag = ~useIntr || ~isCh4 || obj.Filter4_Use_FIFO;
                case {'Filter4_Comparator_Event1_Int','Filter4_Comparator_Event2_Int'}
                    flag = ~useIntr || ~isCh4 || ~obj.Filter4_Enable_Comparator;
                case {'Filter4_FIFO_Overflow_Int','Filter4_SDFM_FIFO_Int'}
                    flag = ~useIntr || ~isCh4 || ~obj.Filter4_Use_FIFO;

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

        function num = getNumOutputsImpl(obj)
            num = 2;
            if(obj.Comparator_Output)
                num = num + 2;
            end
        end



        function varargout = isOutputFixedSizeImpl(obj)
            indx = 1;
            num = getNumOutputsImpl(obj);
            if num>0
                varargout = cell(1,num);

                varargout{indx} = true;
                indx = indx + 1;
                varargout{indx} = false;
                indx = indx + 1;
                if(obj.Comparator_Output)
                    varargout{indx} = true;
                    indx = indx + 1;
                    varargout{indx} = true;
                end
            end
        end


        function varargout = isOutputComplexImpl(obj)
            indx = 1;
            num = getNumOutputsImpl(obj);
            if num>0
                varargout = cell(1,num);
                varargout{indx} = false;
                indx = indx + 1;
                varargout{indx} = false;
                indx = indx + 1;
                if(obj.Comparator_Output == true)
                    varargout{indx} = false;
                    indx = indx + 1;
                    varargout{indx} = false;
                end
            end
        end

        function varargout = getOutputSizeImpl(obj)
            num = getNumOutputsImpl(obj);
            if num>0
                varargout = cell(1,num);
                varargout{1} = [1,1];
                varargout{2} = [16,1];
                if(obj.Comparator_Output == true)
                    varargout{3} = [1,1];
                    varargout{4} = [1,1];
                end
            end
        end

        function varargout = getOutputDataTypeImpl(obj)
            varargout{1} = "uint8";
            if(isequal(obj.Filter_Channel, 'Filter Channel 1') && isequal(obj.Filter1_data_filter_output_rep, 'Filter output is in 16 bits 2 complement format'))
                varargout{2} = "int16";
            elseif(isequal(obj.Filter_Channel, 'Filter Channel 1') && isequal(obj.Filter1_data_filter_output_rep, 'Filter output is in 32 bits 2 complement format'))
                varargout{2} = "int32";
            elseif(isequal(obj.Filter_Channel, 'Filter Channel 2') && isequal(obj.Filter2_data_filter_output_rep, 'Filter output is in 16 bits 2 complement format'))
                varargout{2} = "int16";
            elseif(isequal(obj.Filter_Channel, 'Filter Channel 2') && isequal(obj.Filter2_data_filter_output_rep, 'Filter output is in 32 bits 2 complement format'))
                varargout{2} = "int32";
            elseif(isequal(obj.Filter_Channel, 'Filter Channel 3') && isequal(obj.Filter3_data_filter_output_rep, 'Filter output is in 16 bits 2 complement format'))
                varargout{2} = "int16";
            elseif(isequal(obj.Filter_Channel, 'Filter Channel 3') && isequal(obj.Filter3_data_filter_output_rep, 'Filter output is in 32 bits 2 complement format'))
                varargout{2} = "int32";
            elseif(isequal(obj.Filter_Channel, 'Filter Channel 4') && isequal(obj.Filter4_data_filter_output_rep, 'Filter output is in 16 bits 2 complement format'))
                varargout{2} = "int16";
            elseif(isequal(obj.Filter_Channel, 'Filter Channel 4') && isequal(obj.Filter4_data_filter_output_rep, 'Filter output is in 32 bits 2 complement format'))
                varargout{2} = "int32";
            else
                varargout{2} = "int16";
            end

            if(obj.Comparator_Output == true)
                varargout{3} = "uint32";
                varargout{4} = "uint16";
            end
        end

        function varargout = getOutputNamesImpl(obj)
            indx = 1;
            num = getNumOutputsImpl(obj);
            if (num>0)
                varargout = cell(1,num);

                varargout{indx} = 'DFSTS';
                indx = indx + 1;
                varargout{indx} = 'DFLTX';
                indx = indx + 1;
                if (obj.Comparator_Output == true)
                    varargout{indx} = 'CMPSTS';
                    indx = indx + 1;
                    varargout{indx} = 'CMPD';
                end
            end

        end

        function icon = getIconImpl(~)
            % Define a string as the icon for the System block in Simulink.
            icon = {'SDFM','Type 2.1'};
        end
        % function validatePropertiesImpl(obj)
        %   if (obj.SOCx_acquisition_Window<16)|| (obj.SOCx_acquisition_Window>512)
        %     error("Sample window should lie in the range of 16 to 512");
        %   end
        %
        % end
    end


    methods (Static)
        function name = getDescriptiveName()
            name = 'SDFM';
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
                addIncludeFiles(buildInfo, 'MW_SDFM.h', includeDir);
                addSourceFiles(buildInfo, 'MW_SDFM.c', srcDir);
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

    methods (Static, Access = private)
        function keys = loc_sdsyncKeys()
            % Returns ordered SDSYNC event source key list (PWM0..PWM31 SOCA/SOCB = 0..63).
            keys = {    'SDFM sync source is PWM0 SOCA','SDFM sync source is PWM0 SOCB',...
                'SDFM sync source is PWM1 SOCA','SDFM sync source is PWM1 SOCB',...
                'SDFM sync source is PWM2 SOCA','SDFM sync source is PWM2 SOCB',...
                'SDFM sync source is PWM3 SOCA','SDFM sync source is PWM3 SOCB',...
                'SDFM sync source is PWM4 SOCA','SDFM sync source is PWM4 SOCB',...
                'SDFM sync source is PWM5 SOCA','SDFM sync source is PWM5 SOCB',...
                'SDFM sync source is PWM6 SOCA','SDFM sync source is PWM6 SOCB',...
                'SDFM sync source is PWM7 SOCA','SDFM sync source is PWM7 SOCB',...
                'SDFM sync source is PWM8 SOCA','SDFM sync source is PWM8 SOCB',...
                'SDFM sync source is PWM9 SOCA','SDFM sync source is PWM9 SOCB',...
                'SDFM sync source is PWM10 SOCA','SDFM sync source is PWM10 SOCB',...
                'SDFM sync source is PWM11 SOCA','SDFM sync source is PWM11 SOCB',...
                'SDFM sync source is PWM12 SOCA','SDFM sync source is PWM12 SOCB',...
                'SDFM sync source is PWM13 SOCA','SDFM sync source is PWM13 SOCB',...
                'SDFM sync source is PWM14 SOCA','SDFM sync source is PWM14 SOCB',...
                'SDFM sync source is PWM15 SOCA','SDFM sync source is PWM15 SOCB',...
                'SDFM sync source is PWM16 SOCA','SDFM sync source is PWM16 SOCB',...
                'SDFM sync source is PWM17 SOCA','SDFM sync source is PWM17 SOCB',...
                'SDFM sync source is PWM18 SOCA','SDFM sync source is PWM18 SOCB',...
                'SDFM sync source is PWM19 SOCA','SDFM sync source is PWM19 SOCB',...
                'SDFM sync source is PWM20 SOCA','SDFM sync source is PWM20 SOCB',...
                'SDFM sync source is PWM21 SOCA','SDFM sync source is PWM21 SOCB',...
                'SDFM sync source is PWM22 SOCA','SDFM sync source is PWM22 SOCB',...
                'SDFM sync source is PWM23 SOCA','SDFM sync source is PWM23 SOCB',...
                'SDFM sync source is PWM24 SOCA','SDFM sync source is PWM24 SOCB',...
                'SDFM sync source is PWM25 SOCA','SDFM sync source is PWM25 SOCB',...
                'SDFM sync source is PWM26 SOCA','SDFM sync source is PWM26 SOCB',...
                'SDFM sync source is PWM27 SOCA','SDFM sync source is PWM27 SOCB',...
                'SDFM sync source is PWM28 SOCA','SDFM sync source is PWM28 SOCB',...
                'SDFM sync source is PWM29 SOCA','SDFM sync source is PWM29 SOCB',...
                'SDFM sync source is PWM30 SOCA','SDFM sync source is PWM30 SOCB',...
                'SDFM sync source is PWM31 SOCA','SDFM sync source is PWM31 SOCB'};
        end
    end
end