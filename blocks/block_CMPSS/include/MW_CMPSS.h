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
#ifndef CMPSS_MW_H_
#define CMPSS_MW_H_

#include <stdbool.h>
#include <drivers/cmpss.h>
#include <kernel/dpl/ClockP.h>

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

#include "MW_target_hardware_resources.h"
#include "rtwtypes.h"

typedef struct{
    uint32_T base;
    uint16_T neg_inp_src_high_comp;
    uint16_T pos_inp_src_low_comp;
    boolean_T output_inverted_high_comp;
    boolean_T asynch_high_comp;
    boolean_T output_inverted_low_comp;
    boolean_T asynch_low_comp;
    uint16_T DAC_Load;
    uint16_T DAC_Ref_voltage;
    uint16_T DAC_value_src;
    uint16_T High_comp_digfilt_sample_prescale;
    uint16_T High_comp_digfilt_sample_window;
    uint16_T High_comp_digfilt_threshold;
    uint16_T Low_comp_digfilt_sample_prescale;
    uint16_T Low_comp_digfilt_sample_window;
    uint16_T Low_comp_digfilt_threshold;
    uint16_T signal_ctripouth_high_comp;
    uint16_T signal_ctriph_high_comp;
    uint16_T signal_ctripoutl_low_comp;
    uint16_T signal_ctripl_low_comp;
    boolean_T initialize_dig_high_filter;
    boolean_T initialize_dig_low_filter;
    boolean_T clear_filt_latch_high_filt;
    boolean_T clear_filter_latch_low_filter;
    uint16_T hysterisis_high_comp;
    uint16_T hysterisis_low_comp;
    uint16_T max_ramp_gen_ref_value;
    uint16_T ramp_gen_dec_value;
    uint16_T ramp_gen_delay_value;
    uint16_T pwmSync;
    uint16_T ramp_gen_reset_value;
    uint16_T pwm_blanking;
    boolean_T enable_blanking;
    boolean_T enable_diode_emulation;
    uint8_T cmpss_deactive_signal;
    uint16_T high_comp_dac_value2;
    uint16_T low_comp_dac_value2;
    boolean_T enable_module;
    boolean_T reset_dig_filter_latch_high_comp;
    boolean_T reset_dig_filter_latch_low_comp;
    uint8_T specify_comph_dacramp;
    uint8_T specify_compl_dac;
    uint16_T High_comp_DAC_value;
    uint16_T Low_comp_DAC_value;
    uint16_T High_comp_DAC_value_init;
    uint16_T Low_comp_DAC_value_init;
    uint16_T max_ramp_gen_ref_value_init;
    uint16_T ramp_gen_dec_value_init;
    uint16_T ramp_gen_delay_value_init;
    uint8_T DAC_Src;
} CMPSSSetupStruct;

typedef struct{
    uint32_T base;
    boolean_T Enable_high_comparator;
    boolean_T Enable_low_comparator;
} CMPSSStepStruct;

extern void CMPSS_setup(CMPSSSetupStruct *ptr);
extern void CMPSS_step(CMPSSStepStruct *ptr, const void *sts, const void *sts_latch);
#endif