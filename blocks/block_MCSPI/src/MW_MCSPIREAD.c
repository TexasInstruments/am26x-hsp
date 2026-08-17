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
#include "MW_MCSPIREAD.h"
#include "MW_target_hardware_resources.h"
#include "rtwtypes.h"

void MCSPIREAD_step(MCSPIReadStepStruct *ptr, const void* RxBuffer, uint32_T output_data_len)
{
    MCSPI_ExtendedParams extended_params_rx;
    uint32_T timeout = MCSPI_WAIT_FOREVER;
    uint32_T McspiRxBuffer[output_data_len];
    uint32_T dataWidth;
    uint32_T i;

    if(ptr->Enable_CH0)
    {
        extended_params_rx.channel   = MCSPI_CHANNEL_0;
        extended_params_rx.dataSize  = ptr->CH0_DataSize;
        extended_params_rx.csDisable = ptr->CH0_CSDisable;
    }
    else
    {
        extended_params_rx.channel   = MCSPI_CHANNEL_1;
        extended_params_rx.dataSize  = ptr->CH1_DataSize;
        extended_params_rx.csDisable = ptr->CH1_CSDisable;
    }

    dataWidth = extended_params_rx.dataSize;

    MCSPI_lld_read(gMcspiHandle[ptr->mcspi_instance],
                   McspiRxBuffer, output_data_len,
                   timeout, &extended_params_rx);

    /*
    * Copy received data from McspiRxBuffer into RxBuffer.
    *
    * The LLD (MCSPI_fifoRead8/16/32) walks through McspiRxBuffer using a
    * typed pointer — uint8_t*, uint16_t*, or uint32_t* — and writes one
    * element per word received. This means:
    *
    *   8-bit  (bufWidthShift=0): LLD wrote uint8_T elements consecutively.
    *          4 words packed into each uint32_T slot of McspiRxBuffer.
    *          Must cast to uint8_T* before indexing so each index step
    *          is 1 byte — matching what the LLD wrote.
    *
    *   16-bit (bufWidthShift=1): LLD wrote uint16_T elements consecutively.
    *          2 words packed into each uint32_T slot of McspiRxBuffer.
    *          Must cast to uint16_T* before indexing so each index step
    *          is 2 bytes — matching what the LLD wrote.
    *
    *   32-bit (bufWidthShift=2): LLD wrote uint32_T elements consecutively.
    *          1 word per uint32_T slot — index steps are already 4 bytes.
    *          Direct McspiRxBuffer[i] copy is correct.
    *
    * Indexing McspiRxBuffer[i] directly as uint32_T for 8-bit or 16-bit
    * data skips words — e.g. for 8-bit, McspiRxBuffer[1] jumps 4 bytes
    * ahead but the second word is only 1 byte ahead of the first.
    */
    if(dataWidth < 9U)
    {
        /* 8-bit: cast both source and destination to uint8_T* so
        * pointer indexing steps 1 byte at a time.                */
        const uint8_T *srcPtr8 = (const uint8_T *)McspiRxBuffer;
        uint8_T *dstPtr8 = (uint8_T *)RxBuffer;
        for(i = 0U; i < output_data_len; i++)
        {
            dstPtr8[i] = srcPtr8[i] & 0xFFU;
        }
    }
    else if(dataWidth < 17U)
    {
        /* 16-bit: cast both source and destination to uint16_T* so
        * pointer indexing steps 2 bytes at a time.               */
        const uint16_T *srcPtr16 = (const uint16_T *)McspiRxBuffer;
        uint16_T *dstPtr16 = (uint16_T *)RxBuffer;
        for(i = 0U; i < output_data_len; i++)
        {
            dstPtr16[i] = srcPtr16[i] & 0xFFFFU;
        }
    }
    else
    {
        /* 32-bit: McspiRxBuffer is already uint32_T[], one word per slot.
        * Direct copy — LLD already applied dataWidthBitMask inside
        * MCSPI_fifoRead32 so no additional masking is needed.    */
        const uint32_T *srcPtr32 = (const uint32_T *)McspiRxBuffer;
        uint32_T *dstPtr32 = (uint32_T *)RxBuffer;
        for(i = 0U; i < output_data_len; i++)
        {
            dstPtr32[i] = srcPtr32[i];
        }
    }
}
void MCSPIREAD_release()
{

}