/********************************************************************
* Copyright (C) 2025 Texas Instruments Incorporated.
*
*  Redistribution and use in source and binary forms, with or without
*  modification, are permitted provided that the following conditions
*  are met:
*
*    Redistributions of source code must retain the above copyright
*    notice, this list of conditions and the following disclaimer.
*
*    Redistributions in binary form must reproduce the above copyright
*    notice, this list of conditions and the following disclaimer in the
*    documentation and/or other materials provided with the
*    distribution.
*
*    Neither the name of Texas Instruments Incorporated nor the names of
*    its contributors may be used to endorse or promote products derived
*    from this software without specific prior written permission.
*
*  THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
*  "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
*  LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
*  A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
*  OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
*  SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
*  LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
*  DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
*  THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
*  (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
*  OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
*

*/
#ifndef SDFM_MW_H_
#define SDFM_MW_H_

#include <stdbool.h>
#include <drivers/adc.h>
#include <drivers/sdfm.h>
#include <kernel/dpl/DebugP.h>
#include <drivers/soc.h>
#include <kernel/dpl/ClockP.h>
#include "rtwtypes.h"

#ifdef SOC_AM263X
#include <drivers/hw_include/am263x/cslr_soc.h>
#include <drivers/hw_include/am263x/cslr_soc_baseaddress.h>
#endif

#ifdef SOC_AM263PX
#include <drivers/hw_include/am263px/cslr_soc.h>
#include <drivers/hw_include/am263px/cslr_soc_baseaddress.h>
#endif

#ifdef SOC_AM261X
#include <drivers/hw_include/am261x/cslr_soc.h>
#include <drivers/hw_include/am261x/cslr_soc_baseaddress.h>
#endif

#define SDFM_HTLZ_ENABLE  0x8000 //High Threshold (Z) enabled
#define SDFM_HTLZ_DISABLE 0x0000 //High Threshold (Z) disabled

typedef struct{
    uint32_T base;
    uint16_T filter_channel;
    uint32_T filter1_ch1_sdclk_src;
    uint32_T filter1_sd_modulator_mode;
    boolean_T filter1_enable_data_filter;
    uint16_T filter1_filtertype;
    uint16_T filter1_dosr;
    uint16_T filter1_data_filter_output_rep;
    uint16_T filter1_shift;
    boolean_T filter1_pwm_synchronization;
    uint32_T filter1_src_sdsync_event;
    boolean_T filter1_clear_wait_sync_flag_manually;
    boolean_T filter1_use_fifo;
    uint16_T filter1_fifo_lvl;
    boolean_T filter1_clearfifo_sdsync;
    boolean_T filter1_enable_comparator;
    uint16_T filter1_comparator_filter_type;
    uint16_T filter1_comparator_osr;
    uint32_T filter1_comparator_highlvl_threshold1;
    uint32_T filter1_comparator_highlvl_threshold2;
    uint32_T filter1_comparator_lowlvl_threshold1;
    uint32_T filter1_comparator_lowlvl_threshold2;
    boolean_T filter1_enable_highthresholdz;
    uint16_T filter1_highthresholdz;
    uint32_T filter1_comparator_event1_src;
    boolean_T filter1_use_cevt1;
    boolean_T filter1_initialize_cevt1;
    uint16_T filter1_cevt1_prescale;
    uint16_T filter1_cevt1_threshold;
    uint16_T filter1_cevt1_samplewindow;
    uint32_T filter1_comparator_event2_src;
    boolean_T filter1_use_cevt2;
    boolean_T filter1_initialize_cevt2;
    uint16_T filter1_cevt2_prescale;
    uint16_T filter1_cevt2_threshold;
    uint16_T filter1_cevt2_samplewindow;
    boolean_T use_filter_channel2;
    uint32_T filter2_ch2_sdclk_src;
    uint32_T filter2_sd_modulator_mode;
    boolean_T filter2_enable_data_filter;
    uint16_T filter2_filtertype;
    uint16_T filter2_dosr;
    uint16_T filter2_data_filter_output_rep;
    uint16_T filter2_shift;
    boolean_T filter2_pwm_synchronization;
    uint32_T filter2_src_sdsync_event;
    boolean_T filter2_clear_wait_sync_flag_manually;
    boolean_T filter2_use_fifo;
    uint16_T filter2_fifo_lvl;
    boolean_T filter2_clearfifo_sdsync;
    boolean_T filter2_enable_comparator;
    uint16_T filter2_comparator_filter_type;
    uint16_T filter2_comparator_osr;
    uint32_T filter2_comparator_highlvl_threshold1;
    uint32_T filter2_comparator_highlvl_threshold2;
    uint32_T filter2_comparator_lowlvl_threshold1;
    uint32_T filter2_comparator_lowlvl_threshold2;
    boolean_T filter2_enable_highthresholdz;
    uint16_T filter2_highthresholdz;
    uint32_T filter2_comparator_event1_src;
    boolean_T filter2_use_cevt1;
    boolean_T filter2_initialize_cevt1;
    uint16_T filter2_cevt1_prescale;
    uint16_T filter2_cevt1_threshold;
    uint16_T filter2_cevt1_samplewindow;
    uint32_T filter2_comparator_event2_src;
    boolean_T filter2_use_cevt2;
    boolean_T filter2_initialize_cevt2;
    uint16_T filter2_cevt2_prescale;
    uint16_T filter2_cevt2_threshold;
    uint16_T filter2_cevt2_samplewindow;
    boolean_T use_filter_channel3;
    uint32_T filter3_ch3_sdclk_src;
    uint32_T filter3_sd_modulator_mode;
    boolean_T filter3_enable_data_filter;
    uint16_T filter3_filtertype;
    uint16_T filter3_dosr;
    uint16_T filter3_data_filter_output_rep;
    uint16_T filter3_shift;
    boolean_T filter3_pwm_synchronization;
    uint32_T filter3_src_sdsync_event;
    boolean_T filter3_clear_wait_sync_flag_manually;
    boolean_T filter3_use_fifo;
    uint16_T filter3_fifo_lvl;
    boolean_T filter3_clearfifo_sdsync;
    boolean_T filter3_enable_comparator;
    uint16_T filter3_comparator_filter_type;
    uint16_T filter3_comparator_osr;
    uint32_T filter3_comparator_highlvl_threshold1;
    uint32_T filter3_comparator_highlvl_threshold2;
    uint32_T filter3_comparator_lowlvl_threshold1;
    uint32_T filter3_comparator_lowlvl_threshold2;
    boolean_T filter3_enable_highthresholdz;
    uint16_T filter3_highthresholdz;
    uint32_T filter3_comparator_event1_src;
    boolean_T filter3_use_cevt1;
    boolean_T filter3_initialize_cevt1;
    uint16_T filter3_cevt1_prescale;
    uint16_T filter3_cevt1_threshold;
    uint16_T filter3_cevt1_samplewindow;
    uint32_T filter3_comparator_event2_src;
    boolean_T filter3_use_cevt2;
    boolean_T filter3_initialize_cevt2;
    uint16_T filter3_cevt2_prescale;
    uint16_T filter3_cevt2_threshold;
    uint16_T filter3_cevt2_samplewindow;
    boolean_T use_filter_channel4;
    uint32_T filter4_ch4_sdclk_src;
    uint32_T filter4_sd_modulator_mode;
    boolean_T filter4_enable_data_filter;
    uint16_T filter4_filtertype;
    uint16_T filter4_dosr;
    uint16_T filter4_data_filter_output_rep;
    uint16_T filter4_shift;
    boolean_T filter4_pwm_synchronization;
    uint32_T filter4_src_sdsync_event;
    boolean_T filter4_clear_wait_sync_flag_manually;
    boolean_T filter4_use_fifo;
    uint16_T filter4_fifo_lvl;
    boolean_T filter4_clearfifo_sdsync;
    boolean_T filter4_enable_comparator;
    uint16_T filter4_comparator_filter_type;
    uint16_T filter4_comparator_osr;
    uint32_T filter4_comparator_highlvl_threshold1;
    uint32_T filter4_comparator_highlvl_threshold2;
    uint32_T filter4_comparator_lowlvl_threshold1;
    uint32_T filter4_comparator_lowlvl_threshold2;
    boolean_T filter4_enable_highthresholdz;
    uint16_T filter4_highthresholdz;
    uint32_T filter4_comparator_event1_src;
    boolean_T filter4_use_cevt1;
    boolean_T filter4_initialize_cevt1;
    uint16_T filter4_cevt1_prescale;
    uint16_T filter4_cevt1_threshold;
    uint16_T filter4_cevt1_samplewindow;
    uint32_T filter4_comparator_event2_src;
    boolean_T filter4_use_cevt2;
    boolean_T filter4_initialize_cevt2;
    uint16_T filter4_cevt2_prescale;
    uint16_T filter4_cevt2_threshold;
    uint16_T filter4_cevt2_samplewindow;
    boolean_T use_interrupts;
    boolean_T filter1_modulator_clk_failure_int;
    boolean_T filter2_modulator_clk_failure_int;
    boolean_T filter3_modulator_clk_failure_int;
    boolean_T filter4_modulator_clk_failure_int;
    boolean_T filter1_comparator_event1_int;
    boolean_T filter2_comparator_event1_int;
    boolean_T filter3_comparator_event1_int;
    boolean_T filter4_comparator_event1_int;
    boolean_T filter1_comparator_event2_int;
    boolean_T filter2_comparator_event2_int;
    boolean_T filter3_comparator_event2_int;
    boolean_T filter4_comparator_event2_int;
    boolean_T filter1_fifo_overflow_int;
    boolean_T filter2_fifo_overflow_int;
    boolean_T filter3_fifo_overflow_int;
    boolean_T filter4_fifo_overflow_int;
    boolean_T filter1_data_ack_int;
    boolean_T filter2_data_ack_int;
    boolean_T filter3_data_ack_int;
    boolean_T filter4_data_ack_int;
    boolean_T filter1_sdfm_fifo_int;
    boolean_T filter2_sdfm_fifo_int;
    boolean_T filter3_sdfm_fifo_int;
    boolean_T filter4_sdfm_fifo_int;
    uint32_T data_representation;
    boolean_T filt1_enable_externalreset;
    boolean_T filt2_enable_externalreset;
    boolean_T filt3_enable_externalreset;
    boolean_T filt4_enable_externalreset;
} SDFMSetupStruct;

typedef struct{
    uint32_T base;
    uint16_T filter_channel;
    uint16_T filter1_data_filter_output_rep;
    uint16_T filter2_data_filter_output_rep;
    uint16_T filter3_data_filter_output_rep;
    uint16_T filter4_data_filter_output_rep;
    boolean_T filter1_use_fifo;
    boolean_T filter2_use_fifo;
    boolean_T filter3_use_fifo;
    boolean_T filter4_use_fifo;
    uint16_T filter1_fifo_lvl;
    uint16_T filter2_fifo_lvl;
    uint16_T filter3_fifo_lvl;
    uint16_T filter4_fifo_lvl;
    boolean_T enable_comparator;
    boolean_T filt1_newdata_int;
    boolean_T filt2_newdata_int;
    boolean_T filt3_newdata_int;
    boolean_T filt4_newdata_int;
    boolean_T filt1_fifo_int;
    boolean_T filt2_fifo_int;
    boolean_T filt3_fifo_int;
    boolean_T filt4_fifo_int;


} SDFMStepStruct;

extern void SDFM_setup(SDFMSetupStruct* ptr);
extern void SDFM_step(SDFMStepStruct* ptr, const void *DataFilterStatus, const void *data, const void *outputLen, const void *compStatus, const void *compOutput);

#endif