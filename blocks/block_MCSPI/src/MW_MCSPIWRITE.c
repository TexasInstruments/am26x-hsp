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
#include "MW_MCSPIWRITE.h"
#include "MW_target_hardware_resources.h"
#include "rtwtypes.h"

void MCSPIWRITE_step(MCSPIWriteStepStruct* ptr, uint32_T count, const void* InputData)
{
    MCSPI_ExtendedParams extended_params_tx;
    uint32_T timeout = MCSPI_WAIT_FOREVER;

    if(ptr->Enable_CH0)
    {
        extended_params_tx.channel   = MCSPI_CHANNEL_0;
        extended_params_tx.dataSize  = ptr->CH0_DataSize;
        extended_params_tx.csDisable = ptr->CH0_CSDisable;
    }
    else
    {
        extended_params_tx.channel   = MCSPI_CHANNEL_1;
        extended_params_tx.dataSize  = ptr->CH1_DataSize;
        extended_params_tx.csDisable = ptr->CH1_CSDisable;
    }

    /* count is the number of words to transmit.
    * InputData is already correctly formatted by Simulink —
    * the LLD reads it via typed pointer internally (fifoWrite8/16/32)
    * based on dataSize, same as the read path uses fifoRead8/16/32.
    * No intermediate copy or cnt calculation needed.              */
    MCSPI_lld_write(gMcspiHandle[ptr->mcspi_instance],
                    (void *)InputData,
                    count,
                    timeout,
                    &extended_params_tx);
}

void MCSPIWRITE_release()
{

}