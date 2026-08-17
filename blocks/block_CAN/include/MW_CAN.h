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
#ifndef CAN_MW_H_
#define CAN_MW_H_


#include <stdbool.h>
#include <drivers/mcan.h>
#include <drivers/soc.h>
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
    uint32_T instance;
    boolean_T Interrupt_status;
    boolean_T RXFIFO0newmsg;
    boolean_T RXFIFO0wtrmark;
    boolean_T RXFIFO0full;
    boolean_T RXFIFO0msglost;
    boolean_T RXFIFO1newmsg;
    boolean_T RXFIFO1wtrmark;
    boolean_T RXFIFO1full;
    boolean_T RXFIFO1msglost;
    boolean_T Highprioritymsg;
    boolean_T TXcomplete;
    boolean_T TXcancellationfin;
    boolean_T TXFIFOempty;
    boolean_T TXEventFIFOnewentry;
    boolean_T TXEventFIFOwatermark;
    boolean_T TXEventFIFOfull;
    boolean_T TXEventFIFOelementlost;
    boolean_T Timestampwraparound;
    boolean_T MsgRAMacsfail;
    boolean_T Timeoutoccured;
    boolean_T MsgstrdedRxbuf;
    boolean_T Biterrorcorr;
    boolean_T Biterruncorr;
    boolean_T Errorloggingovf;
    boolean_T Errorpassive;
    boolean_T Warningstatus;
    boolean_T Busoffstatus;
    boolean_T Watchdogintr;
    boolean_T Protocolerrarbitphase;
    boolean_T Protocolerrdataphase;
    boolean_T Accsresaddr;
}CANINTSTATUS_step_struct;

extern void
CANINTSTATUS_step(CANINTSTATUS_step_struct *ptr, const void* intstatus, const void* IR_reg);

extern void
CANWRITE_step(uint32_T base, uint32_T instance, uint32_T txID, uint32_T len, const void* datainput, boolean_T enable_blockingtx);

extern void
CANWRITE_release(uint32_T base);


#endif