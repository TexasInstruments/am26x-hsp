/********************************************************************
* Copyright (C) 2025 Texas Instruments Incorporated.
*
*  Redistribution and use in source and binary forms, with or without
*  modification, are permitted provided that the following conditions
*  are met:SOC_AM263X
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
#ifndef EQEP_MW_H_
#define EQEP_MW_H_

#include <stdbool.h>
#include <drivers/soc.h>
#include <drivers/eqep.h>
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

typedef struct{

    uint32_T base;
    EQEP_StrobeSource strbsrc;
    boolean_T invertQEPA;
    boolean_T invertQEPB;
    boolean_T invertIndex;
    boolean_T invertStrobe;
    uint16_T posCntrSrc;
    uint16_T resolution;
    uint16_T swap;
    boolean_T changeDirIndx;
    EQEP_EmulationMode emulationMode;
    EQEP_PositionResetMode posCntrMode;
    boolean_T enableUnitTimer;
    uint32_T unitTimerPeriod;
    boolean_T enableWatchdog;
    uint32_T QEPCaptureLatch;
    uint32_T StrobeEventLatch;
    uint32_T IndexEventLatch;
    EQEP_QMAMode QMAModuleMode;
    uint16_T PositionStrobeEvents;
    uint16_T PositionIndexEvents;
    boolean_T SWInitPositionCntr;
    uint32_T initialPosition;
    boolean_T Enable_PositionCntr;
    boolean_T Config_Pos_CmpUnit;
    uint16_T SPSEL;
    uint16_T Pos_Cmp_ShadowLoad;
    uint32_T compareValues;
    uint32_T compareCycles;
    boolean_T EnablePosCmpUnit;
    boolean_T Config_Edge_CapUnit;
    EQEP_CAPCLKPrescale Capture_Prescaler;
    EQEP_UPEVNTPrescale evntPrescale;
    boolean_T Enable_edgecaptureunit;
    uint32_T maxPosition;
    uint32_T posCntr;
    uint16_T watchdogTimerPrd;
    uint16_T watchdogTimerValue;
    EQEP_Source QEPASource;
    EQEP_Source QEPBSource;
    EQEP_Source IndexSource;
    boolean_T Use_Interrupt;
    boolean_T Enable_Interrupt;
    boolean_T Global_int_flag;
    boolean_T Position_cntr_error;
    boolean_T Quad_phase_error;
    boolean_T Quad_dir_change;
    boolean_T Watchdog_timeout;
    boolean_T Pos_cntr_underflow;
    boolean_T Pos_cntr_overflow;
    boolean_T Pos_cmp_ready;
    boolean_T Pos_cmp_match;
    boolean_T Strobe_event_latch;
    boolean_T Index_event_latch;
    boolean_T Unit_timeout;
    boolean_T QMA_error;

}EQEPSetupStruct;

typedef struct{

    uint32_T base;
    boolean_T getPositionCounter;
    boolean_T getDirectionFlagValue;
    boolean_T CaptureTimerValue;
    boolean_T CapturePeriodValue;
    boolean_T CaptureTimerLatchValue;
    boolean_T CapturePeriodLatchValue;
    boolean_T PositionCounterLatchValue;
    boolean_T WatchdogTimerValue;
    boolean_T IndexPositionLatchValue;
    boolean_T StrobePositionLatchValue;
    uint32_T QEPCaptureLatch;
    uint32_T StrobeEventLatch;
    uint32_T IndxEventLatch;
    boolean_T use_interrupt;
    boolean_T enable_interrupt;
    boolean_T strobe_pos_latch_intr;
    boolean_T indx_pos_latch_intr;
    boolean_T unit_timeout_intr;

}EQEPStepStruct;

typedef struct{

}EQEPReleaseStruct;

extern void
EQEP_setup(EQEPSetupStruct *ptr);

extern void
EQEP_step(EQEPStepStruct *ptr, const void *EQEPOutput, const void *directionOutput);

extern void
EQEP_release(EQEPReleaseStruct *ptr);
#endif