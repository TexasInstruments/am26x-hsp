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
#ifndef MCSPICONTROLLER_MW_H_
#define MCSPICONTROLLER_MW_H_

#include <stdbool.h>
#include <drivers/mcspi.h>
#include <kernel/dpl/DebugP.h>
#include <drivers/soc.h>
#include "MW_target_hardware_resources.h"
#include "rtwtypes.h"


typedef struct{
    uint32_T base;
    uint8_T mcspi_instance;
    boolean_T Enable_CH0;
    boolean_T Enable_CH1;
    uint8_T CH0_DataSize;
    uint8_T CH1_DataSize;
    boolean_T CH0_CSDisable;
    boolean_T CH1_CSDisable;
    uint8_T dataType;
    uint32_T output_data_length;
}MCSPIControllerTxStepStruct;

extern MCSPILLD_Handle gMcspiHandle[5U];

void MCSPICONTROLLERTX_step(MCSPIControllerTxStepStruct* ptr, uint32_T count, const void* InputData, const void* output_len, const void* InpRxBuffer);
void MCSPICONTROLLERTX_release();

#endif