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

#include <stdbool.h>
#include "MW_CHAR.h"

void CHAR_step1(const void *dataInput, uint8_T dataType, const void *numOutputElements, uint8_T inputLen, const void *dataOutput)
{
    const void* ptr;
    uint8_T Buffer[1024] = {0};

    uint32_T b = 0;;
    uint8_T a;
    uint8_T *data_output = (uint8_T *)dataOutput;
    uint8_T *ptr1 = (uint8_T *)numOutputElements;
    *ptr1 = 0;

    for(uint8_T i = 0; i< inputLen; i++)
    {
        ptr = &Buffer[0U];
        if(dataType == 0)
        {
            b = (double)b;
            b = *(double *)dataInput;
            dataInput+=8;
        }
        else if(dataType == 1)
        {
            b = (float)b;
            b = *(float *)dataInput;
            dataInput+=4;
        }
        else if(dataType == 2)
        {
            b = (uint32_T)b;
            b = *(uint32_T *)dataInput;
            dataInput+=4;
        }
        else if(dataType == 3)
        {
            b = (int32_T)b;
            b = *(int32_T *)dataInput;
            dataInput+=4;
        }
        else if(dataType == 4)
        {
            b = (int16_T)b;
            b = *(int16_T *)dataInput;
            dataInput+=2;
        }
        else if(dataType == 5)
        {
            b = (uint16_T)b;
            b = *(uint16_T *)dataInput;
            dataInput+=2;
        }
        else if(dataType == 6)
        {
            b = (int8_T)b;
            b = *(int8_T *)dataInput;
            dataInput++;
        }
        else if(dataType == 7)
        {
            b = (uint8_T)b;
            b = *(uint8_T *)dataInput;
            dataInput++;
        }
        else if(dataType == 8)
        {
            b = (boolean_T)b;
            b = *(boolean_T *)dataInput;
            dataInput++;
        }

        uint8_T n1 = sprintf((char *)ptr,"%d", b);


        a = 0;
        while(a < (n1))
        {
            *data_output = Buffer[a];
            data_output++;
            a++;
        }
        *data_output = (uint8_T)(32);
        data_output++;
        *ptr1 = (uint8_T)(((uint32_T)*ptr1 + (uint32_T)(n1 + 1)) & 0xFFU);
    }

}
