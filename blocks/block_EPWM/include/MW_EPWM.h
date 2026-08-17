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
#ifndef EPWM_MW_H_
#define EPWM_MW_H_

#include <stdbool.h>
#include <drivers/epwm.h>
#include <drivers/soc.h>
#include <kernel/dpl/ClockP.h>
#include <kernel/dpl/CycleCounterP.h>
#include <calibration/sfo.h>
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

#define HWREGH(x)       (*((volatile unsigned short *)(x)))
typedef struct {
    uint32_T base;
    uint32_T instance;
    EPWM_EmulationMode emulation_mode;
    EPWM_ClockDivider tbclk;
    EPWM_HSClockDivider hsclkdiv;
    uint16_T timebaseperiod;
    boolean_T enable_timebase_global_load_mode;
    uint16_T globalLoadRegister;
    EPWM_PeriodLoadMode period_load;
    EPWM_PeriodShadowLoadMode periodShadowLoadMode;
    uint16_T timeBaseCountValue;
    EPWM_TimeBaseCountMode counterMode;
    boolean_T phaseShiftLoadEnable;
    uint16_T phaseCount;
    boolean_T SoftwareForceSyncOut;
    boolean_T CounterZeroSyncOut;
    boolean_T CounterCompareBSyncOut;
    boolean_T CounterCompareCSyncOut;
    boolean_T CounterCompareDSyncOut;
    boolean_T DCAEVT1SyncOut;
    boolean_T DCAEVT2SyncOut;
    EPWM_SyncInPulseSource syncInPulseSource;
    EPWM_OneShotSyncOutTrigger oneShotTrigger;
} TimeBaseStruct;

typedef struct{
    uint32_T base;
    EPWM_CounterCompareModule counter_cmpa_module;
    uint16_T counter_cmpa_value;
    boolean_T EnableGlobalLoadCMPA;
    uint16_T GlobalLoadRegisterCMPA;
    boolean_T EnableShadowLoadCMPA;
    EPWM_CounterCompareLoadMode ShadowAMode;
    boolean_T Enable_LinkCMPA;
    EPWM_CurrentLink CMPACurrentLink;
    EPWM_CounterCompareModule counter_cmpb_module;
    uint16_T counter_cmpb_value;
    boolean_T EnableGlobalLoadCMPB;
    uint16_T GlobalLoadRegisterCMPB;
    boolean_T EnableShadowLoadCMPB;
    EPWM_CounterCompareLoadMode ShadowBMode;
    boolean_T Enable_LinkCMPB;
    EPWM_CurrentLink CMPBCurrentLink;
    EPWM_CounterCompareModule counter_cmpc_module;
    uint16_T counter_cmpc_value;
    boolean_T EnableGlobalLoadCMPC;
    uint16_T GlobalLoadRegisterCMPC;
    boolean_T EnableShadowLoadCMPC;
    EPWM_CounterCompareLoadMode ShadowCMode;
    boolean_T Enable_LinkCMPC;
    EPWM_CurrentLink CMPCCurrentLink;
    EPWM_CounterCompareModule counter_cmpd_module;
    uint16_T counter_cmpd_value;
    boolean_T EnableGlobalLoadCMPD;
    uint16_T GlobalLoadRegisterCMPD;
    boolean_T EnableShadowLoadCMPD;
    EPWM_CounterCompareLoadMode ShadowDMode;
    boolean_T Enable_LinkCMPD;
    EPWM_CurrentLink CMPDCurrentLink;


} CounterCompareStruct;

typedef struct{
    uint32_T base;
    boolean_T Enable_softwareForceGlobalLoad;
    uint16_T GlobalLoadRegisterContSWForce;
    EPWM_ActionQualifierContForce cont_force_shadow_mode;
    EPWM_ActionQualifierTriggerSource AQ_T1_TriggerSource;
    EPWM_ActionQualifierTriggerSource AQ_T2_TriggerSource;
    boolean_T Enable_ePWMXAGlobalLoad;
    uint16_T ePWMXAGlobalLoadRegister;
    boolean_T Enable_ePWMXAShadowMode;
    EPWM_ActionQualifierModule AQ_ModuleA;
    EPWM_ActionQualifierLoadMode  ePWMXAShadowLoadEvent;
    EPWM_ActionQualifierOutput ePWMXA_OneTimeSWForceAction;
    EPWM_ActionQualifierSWOutput ePWMXA_ContSWForceAction;
    EPWM_ActionQualifierOutput ePWMXA_TbctrZero;
    EPWM_ActionQualifierOutput ePWMXA_TbctrPrd;
    EPWM_ActionQualifierOutput ePWMXA_TbctrCMPAUp;
    EPWM_ActionQualifierOutput ePWMXA_TbctrCMPADown;
    EPWM_ActionQualifierOutput ePWMXA_TbctrCMPBUp;
    EPWM_ActionQualifierOutput ePWMXA_TbctrCMPBDown;
    EPWM_ActionQualifierOutput ePWMXA_TbctrT1Up;
    EPWM_ActionQualifierOutput ePWMXA_TbctrT1Down;
    EPWM_ActionQualifierOutput ePWMXA_TbctrT2Up;
    EPWM_ActionQualifierOutput ePWMXA_TbctrT2Down;
    boolean_T Enable_ePWMXBGlobalLoad;
    uint16_T ePWMXBGlobalLoadRegister;
    boolean_T Enable_ePWMXBShadowMode;
    EPWM_ActionQualifierModule AQ_ModuleB;
    EPWM_ActionQualifierLoadMode  ePWMXBShadowLoadEvent;
    EPWM_ActionQualifierOutput ePWMXB_OneTimeSWForceAction;
    EPWM_ActionQualifierSWOutput ePWMXB_ContSWForceAction;
    EPWM_ActionQualifierOutput ePWMXB_TbctrZero;
    EPWM_ActionQualifierOutput ePWMXB_TbctrPrd;
    EPWM_ActionQualifierOutput ePWMXB_TbctrCMPAUp;
    EPWM_ActionQualifierOutput ePWMXB_TbctrCMPADown;
    EPWM_ActionQualifierOutput ePWMXB_TbctrCMPBUp;
    EPWM_ActionQualifierOutput ePWMXB_TbctrCMPBDown;
    EPWM_ActionQualifierOutput ePWMXB_TbctrT1Up;
    EPWM_ActionQualifierOutput ePWMXB_TbctrT1Down;
    EPWM_ActionQualifierOutput ePWMXB_TbctrT2Up;
    EPWM_ActionQualifierOutput ePWMXB_TbctrT2Down;
} ActionQualifierStruct;

typedef struct{
    uint32_T base;
    boolean_T advanced_epwm_tripzone_actions;
    EPWM_TripZoneAdvancedAction TZB_D;
    EPWM_TripZoneAdvancedAction TZB_U;
    EPWM_TripZoneAdvancedAction TZA_D;
    EPWM_TripZoneAdvancedAction TZA_U;
    EPWM_TripZoneAdvancedAction DCAEVT1_U;
    EPWM_TripZoneAdvancedAction DCAEVT1_D;
    EPWM_TripZoneAdvancedAction DCAEVT2_U;
    EPWM_TripZoneAdvancedAction DCAEVT2_D;
    EPWM_TripZoneAdvancedAction DCBEVT1_U;
    EPWM_TripZoneAdvancedAction DCBEVT1_D;
    EPWM_TripZoneAdvancedAction DCBEVT2_U;
    EPWM_TripZoneAdvancedAction DCBEVT2_D;
    EPWM_TripZoneAction TZA_Event;
    EPWM_TripZoneAction TZB_Event;
    EPWM_TripZoneAction DCAEVT1_Event;
    EPWM_TripZoneAction DCAEVT2_Event;
    EPWM_TripZoneAction DCBEVT1_Event;
    EPWM_TripZoneAction DCBEVT2_Event;
    boolean_T enable_EPWM_TZ_SIGNAL_OSHT1;
    boolean_T enable_EPWM_TZ_SIGNAL_OSHT2;
    boolean_T enable_EPWM_TZ_SIGNAL_OSHT3;
    boolean_T enable_EPWM_TZ_SIGNAL_OSHT4;
    boolean_T enable_EPWM_TZ_SIGNAL_OSHT5;
    boolean_T enable_EPWM_TZ_SIGNAL_OSHT6;
    boolean_T enable_EPWM_TZ_SIGNAL_DCAEVT1;
    boolean_T enable_EPWM_TZ_SIGNAL_DCBEVT1;
    boolean_T enable_EPWM_TZ_SIGNAL_CBC1;
    boolean_T enable_EPWM_TZ_SIGNAL_CBC2;
    boolean_T enable_EPWM_TZ_SIGNAL_CBC3;
    boolean_T enable_EPWM_TZ_SIGNAL_CBC4;
    boolean_T enable_EPWM_TZ_SIGNAL_CBC5;
    boolean_T enable_EPWM_TZ_SIGNAL_CBC6;
    boolean_T enable_EPWM_TZ_SIGNAL_DCAEVT2;
    boolean_T enable_EPWM_TZ_SIGNAL_DCBEVT2;
    EPWM_CycleByCycleTripZoneClearMode CBC_Clear_Event;
    boolean_T CBC_interrupt;
    boolean_T OneShot_interrupt;
    boolean_T DCAEVT1_interrupt;
    boolean_T DCAEVT2_interrupt;
    boolean_T DCBEVT1_interrupt;
    boolean_T DCBEVT2_interrupt;
}TripZoneStruct;

typedef struct{
    uint32_T base;
    EPWM_DigitalCompareFilterInput DCFilter_InputEventSource;
    boolean_T EnableBlankingWindow;
    EPWM_DigitalCompareBlankingPulse BWStartEvent;
    boolean_T Enable_MixedEvent_TBCTRZero;
    boolean_T Enable_MixedEvent_TBCTRPeriod;
    boolean_T Enable_MixedEvent_TBCTRCMPAIncreasing;
    boolean_T Enable_MixedEvent_TBCTRCMPADecreasing;
    boolean_T Enable_MixedEvent_TBCTRCMPBIncreasing;
    boolean_T Enable_MixedEvent_TBCTRCMPBDecreasing;
    boolean_T Enable_MixedEvent_TBCTRCMPCIncreasing;
    boolean_T Enable_MixedEvent_TBCTRCMPCDecreasing;
    boolean_T Enable_MixedEvent_TBCTRCMPDIncreasing;
    boolean_T Enable_MixedEvent_TBCTRCMPDDecreasing;
    uint16_T BW_Offset;
    uint16_T BW_Length;
    boolean_T Enable_InvertBW;
    boolean_T Enable_DCCounterCapture;
    boolean_T Enable_ShadowMode;
    boolean_T Enable_EdgeFilter;
    EPWM_DigitalCompareEdgeFilterMode edgeMode;
    EPWM_DigitalCompareEdgeFilterEdgeCount edgeCount;
    boolean_T Enable_EdgeFilterValleyCapture;
    EPWM_ValleyTriggerSource trigger;
    uint16_T startCount;
    uint16_T stopCount;
    boolean_T selectDelayedOutputEdgeFilter;
    uint16_T DelayOffset;
    EPWM_ValleyDelayMode delayMode;
    EPWM_DigitalCompareTripInput TripInputDCAH;
    EPWM_DigitalCompareTripInput TripInputDCAL;
    EPWM_TripZoneDigitalCompareOutputEvent Compare1A_Condition;
    EPWM_TripZoneDigitalCompareOutputEvent Compare2A_Condition;
    boolean_T Enable_ADCSOCDCAEVT1;
    boolean_T Enable_SYNCOUTDCAEVT1;
    EPWM_DigitalCompareSyncMode SynchModeDCAEVT1;
    EPWM_DigitalCompareEventSource SignalSourceDCAEVT1;
    EPWM_DigitalCompareCBCLatchMode CBCLatchModeDCAEVT1;
    EPWM_DigitalCompareCBCLatchClearEvent CBCLatchClearDCAEVT1;
    EPWM_DigitalCompareSyncMode SynchModeDCAEVT2;
    EPWM_DigitalCompareEventSource SignalSourceDCAEVT2;
    EPWM_DigitalCompareCBCLatchMode CBCLatchModeDCAEVT2;
    EPWM_DigitalCompareCBCLatchClearEvent CBCLatchClearDCAEVT2;
    EPWM_DigitalCompareTripInput TripInputDCBH;
    EPWM_DigitalCompareTripInput TripInputDCBL;
    EPWM_TripZoneDigitalCompareOutputEvent Compare1B_Condition;
    EPWM_TripZoneDigitalCompareOutputEvent Compare2B_Condition;
    boolean_T Enable_ADCSOCDCBEVT1;
    boolean_T Enable_SYNCOUTDCBEVT1;
    EPWM_DigitalCompareSyncMode SynchModeDCBEVT1;
    EPWM_DigitalCompareEventSource SignalSourceDCBEVT1;
    EPWM_DigitalCompareCBCLatchMode CBCLatchModeDCBEVT1;
    EPWM_DigitalCompareCBCLatchClearEvent CBCLatchClearDCBEVT1;
    EPWM_DigitalCompareSyncMode SynchModeDCBEVT2;
    EPWM_DigitalCompareEventSource SignalSourceDCBEVT2;
    EPWM_DigitalCompareCBCLatchMode CBCLatchModeDCBEVT2;
    EPWM_DigitalCompareCBCLatchClearEvent CBCLatchClearDCBEVT2;
    boolean_T Enable_Edge_Detection;
    EPWM_DigitalCompareTripInput Capture_Input;
    uint8_T Invert_Capture_Input_Polarity;
    EPWM_DigitalCompareTripInput Capture_Gate;
    uint8_T Capture_Gate_Polarity_Sel;
    boolean_T Capture_Input_Trip1;
    boolean_T Capture_Input_Trip2;
    boolean_T Capture_Input_Trip3;
    boolean_T Capture_Input_Trip4;
    boolean_T Capture_Input_Trip5;
    boolean_T Capture_Input_Trip6;
    boolean_T Capture_Input_Trip7;
    boolean_T Capture_Input_Trip8;
    boolean_T Capture_Input_Trip9;
    boolean_T Capture_Input_Trip10;
    boolean_T Capture_Input_Trip11;
    boolean_T Capture_Input_Trip12;
    boolean_T Capture_Input_Trip13;
    boolean_T Capture_Input_Trip14;
    boolean_T Capture_Input_Trip15;
    boolean_T Capture_Gate_Trip1;
    boolean_T Capture_Gate_Trip2;
    boolean_T Capture_Gate_Trip3;
    boolean_T Capture_Gate_Trip4;
    boolean_T Capture_Gate_Trip5;
    boolean_T Capture_Gate_Trip6;
    boolean_T Capture_Gate_Trip7;
    boolean_T Capture_Gate_Trip8;
    boolean_T Capture_Gate_Trip9;
    boolean_T Capture_Gate_Trip10;
    boolean_T Capture_Gate_Trip11;
    boolean_T Capture_Gate_Trip12;
    boolean_T Capture_Gate_Trip13;
    boolean_T Capture_Gate_Trip14;
    boolean_T Capture_Gate_Trip15;
    boolean_T DCAHighCombTrip1;
    boolean_T DCAHighCombTrip2;
    boolean_T DCAHighCombTrip3;
    boolean_T DCAHighCombTrip4;
    boolean_T DCAHighCombTrip5;
    boolean_T DCAHighCombTrip6;
    boolean_T DCAHighCombTrip7;
    boolean_T DCAHighCombTrip8;
    boolean_T DCAHighCombTrip9;
    boolean_T DCAHighCombTrip10;
    boolean_T DCAHighCombTrip11;
    boolean_T DCAHighCombTrip12;
    boolean_T DCAHighCombTrip13;
    boolean_T DCAHighCombTrip14;
    boolean_T DCAHighCombTrip15;
    boolean_T DCALowCombTrip1;
    boolean_T DCALowCombTrip2;
    boolean_T DCALowCombTrip3;
    boolean_T DCALowCombTrip4;
    boolean_T DCALowCombTrip5;
    boolean_T DCALowCombTrip6;
    boolean_T DCALowCombTrip7;
    boolean_T DCALowCombTrip8;
    boolean_T DCALowCombTrip9;
    boolean_T DCALowCombTrip10;
    boolean_T DCALowCombTrip11;
    boolean_T DCALowCombTrip12;
    boolean_T DCALowCombTrip13;
    boolean_T DCALowCombTrip14;
    boolean_T DCALowCombTrip15;
    boolean_T DCBHighCombTrip1;
    boolean_T DCBHighCombTrip2;
    boolean_T DCBHighCombTrip3;
    boolean_T DCBHighCombTrip4;
    boolean_T DCBHighCombTrip5;
    boolean_T DCBHighCombTrip6;
    boolean_T DCBHighCombTrip7;
    boolean_T DCBHighCombTrip8;
    boolean_T DCBHighCombTrip9;
    boolean_T DCBHighCombTrip10;
    boolean_T DCBHighCombTrip11;
    boolean_T DCBHighCombTrip12;
    boolean_T DCBHighCombTrip13;
    boolean_T DCBHighCombTrip14;
    boolean_T DCBHighCombTrip15;
    boolean_T DCBLowCombTrip1;
    boolean_T DCBLowCombTrip2;
    boolean_T DCBLowCombTrip3;
    boolean_T DCBLowCombTrip4;
    boolean_T DCBLowCombTrip5;
    boolean_T DCBLowCombTrip6;
    boolean_T DCBLowCombTrip7;
    boolean_T DCBLowCombTrip8;
    boolean_T DCBLowCombTrip9;
    boolean_T DCBLowCombTrip10;
    boolean_T DCBLowCombTrip11;
    boolean_T DCBLowCombTrip12;
    boolean_T DCBLowCombTrip13;
    boolean_T DCBLowCombTrip14;
    boolean_T DCBLowCombTrip15;


}DigitalCompareStruct;

typedef struct{
    uint32_T base;
    uint16_T RisingEdgeDelayInput;
    uint16_T FallingEdgeDelayInput;
    EPWM_DeadBandPolarity RED_DeadBandPolarity;
    EPWM_DeadBandPolarity FED_DeadBandPolarity;
    boolean_T Enable_RisingEdgeDelay;
    uint16_T Rising_Edge_Delay_Value;
    boolean_T Enable_FallingEdgeDelay;
    uint16_T Falling_Edge_Delay_Value;
    boolean_T Swap_Output_ePWMXA;
    boolean_T Swap_Output_ePWMXB;
    boolean_T Enable_DeadbandControlGlobalLoad;
    uint16_T DeadbandGlobalLoadRegister;
    boolean_T Enable_DeadbandControlShadowMode;
    EPWM_DeadBandControlLoadMode DeadbandLoadMode;
    boolean_T Enable_REDGlobalLoad;
    uint16_T REDGlobalLoadRegister;
    boolean_T Enable_REDShadowMode;
    EPWM_RisingEdgeDelayLoadMode RisingEdgeLoadMode;
    boolean_T Enable_FEDGlobalLoad;
    uint16_T FEDGlobalLoadRegister;
    boolean_T Enable_FEDShadowMode;
    EPWM_FallingEdgeDelayLoadMode FallingEdgeLoadMode;
    EPWM_DeadBandClockMode DeadBandClockRate;


}DeadBandStruct;

typedef struct{
    uint32_T base;
    boolean_T UseChopper;
    uint16_T DutyCycle;
    uint16_T freqDiv;
    uint16_T FirstPulseWidth;
}ChopperStruct;

typedef struct{
    uint32_T base;
    boolean_T Enable_EPWMInterrupt;
    boolean_T Enable_RisingEdgeDelay;
    uint16_T InterruptEventSource;
    boolean_T Enable_EventMixedSourceTbctrZero;
    boolean_T Enable_EventMixedSourceTbctrPeriod;
    boolean_T Enable_EventMixedSourceTbctrCMPAInc;
    boolean_T Enable_EventMixedSourceTbctrCMPADec;
    boolean_T Enable_EventMixedSourceTbctrCMPBInc;
    boolean_T Enable_EventMixedSourceTbctrCMPBDec;
    boolean_T Enable_EventMixedSourceTbctrCMPCInc;
    boolean_T Enable_EventMixedSourceTbctrCMPCDec;
    boolean_T Enable_EventMixedSourceTbctrCMPDInc;
    boolean_T Enable_EventMixedSourceTbctrCMPDDec;
    boolean_T Enable_EventMixedSourceDCxEVT1;
    uint16_T eventCount;
    boolean_T Enable_InterruptEventCountInitialValue;
    uint16_T EventCountInitValue;
    boolean_T SOCATriggerEnable;
    EPWM_ADCStartOfConversionSource SOCASource;
    boolean_T Enable_SOCAMixedSourceTbctrZero;
    boolean_T Enable_SOCAMixedSourceTbctrPeriod;
    boolean_T Enable_SOCAMixedSourceTbctrCMPAInc;
    boolean_T Enable_SOCAMixedSourceTbctrCMPADec;
    boolean_T Enable_SOCAMixedSourceTbctrCMPBInc;
    boolean_T Enable_SOCAMixedSourceTbctrCMPBDec;
    boolean_T Enable_SOCAMixedSourceTbctrCMPCInc;
    boolean_T Enable_SOCAMixedSourceTbctrCMPCDec;
    boolean_T Enable_SOCAMixedSourceTbctrCMPDInc;
    boolean_T Enable_SOCAMixedSourceTbctrCMPDDec;
    boolean_T Enable_SOCAMixedSourceDCxEVT1;
    uint16_T SOCA_TriggerEventCount;
    boolean_T Enable_SOCATriggerEventCountInit;
    uint16_T SOCATriggerInitValue;
    boolean_T SOCA_ForceInterruptEvent;
    boolean_T SOCBTriggerEnable;
    EPWM_ADCStartOfConversionSource SOCBSource;
    boolean_T Enable_SOCBMixedSourceTbctrZero;
    boolean_T Enable_SOCBMixedSourceTbctrPeriod;
    boolean_T Enable_SOCBMixedSourceTbctrCMPAInc;
    boolean_T Enable_SOCBMixedSourceTbctrCMPADec;
    boolean_T Enable_SOCBMixedSourceTbctrCMPBInc;
    boolean_T Enable_SOCBMixedSourceTbctrCMPBDec;
    boolean_T Enable_SOCBMixedSourceTbctrCMPCInc;
    boolean_T Enable_SOCBMixedSourceTbctrCMPCDec;
    boolean_T Enable_SOCBMixedSourceTbctrCMPDInc;
    boolean_T Enable_SOCBMixedSourceTbctrCMPDDec;
    boolean_T Enable_SOCBMixedSourceDCxEVT1;
    uint16_T SOCB_TriggerEventCount;
    boolean_T Enable_SOCBTriggerEventCountInit;
    uint16_T SOCBTriggerInitValue;
    boolean_T SOCB_ForceInterruptEvent;
}EventTriggerStruct;

typedef struct{
    uint32_T base;
    boolean_T Enable_HRPWMSupport;
    boolean_T Enable_AutomaticHRMSTEPScaling;
    boolean_T Enable_SFOLibrary;
    HRPWM_MEPCtrlMode ControlModeChannelA;
    HRPWM_MEPCtrlMode ControlModeChannelB;
    uint16_T hrPhaseCount;
    HRPWM_SyncPulseSource HRPWMSyncSource;
    boolean_T HighResolutionPhaseEnable;
    HRPWM_MEPEdgeMode ChannelAEdgeMode;
    uint16_T HighResolutionCMPA;
    HRPWM_LoadMode CMPAHRLoadEvent;
    HRPWM_MEPEdgeMode ChannelBEdgeMode;
    uint16_T HighResolutionCMPB;
    HRPWM_LoadMode CMPBHRLoadEvent;
    boolean_T Enable_HRPWMHighResolutionPeriodLoad;
    uint16_T hrPeriodCount;
    HRPWM_MEPDeadBandEdgeMode DeadbandEdgeMode;
    uint16_T hrREDDelay;
    HRPWM_LoadMode REDLoadMode;
    boolean_T Swap_AB_Outputs;
    HRPWM_ChannelBOutput EPWMxBOutputPath;
    uint16_T hrFEDDelay;
    HRPWM_LoadMode FEDLoadMode;
    uint16_T MEP_SCALE;
}HRPWMStruct;

typedef struct{
    uint32_T base;
    uint32_T instance;
    boolean_T enable_XCMP;
    boolean_T enable_Split;
    EPWM_XCMP_ALLOC_CMPA xcmp_cmpa;
    EPWM_XCMP_ALLOC_CMPB xcmp_cmpb;
    EPWM_XCMPXloadCtlLoadMode load_mode;
    EPWM_XCMP_XLOADCTL_SHDWLEVEL shadow_level;
    EPWM_XCMP_XLOADCTL_SHDWBUFPTR shadow_register_load_once;
    uint8_T rpt_cnt_shdw_buffer2;
    uint8_T rpt_cnt_shdw_buffer3;
    uint16_T xcmp1_active;
    uint16_T xcmp2_active;
    uint16_T xcmp3_active;
    uint16_T xcmp4_active;
    uint16_T xcmp5_active;
    uint16_T xcmp6_active;
    uint16_T xcmp7_active;
    uint16_T xcmp8_active;
    uint16_T xcmp1_shadow1;
    uint16_T xcmp2_shadow1;
    uint16_T xcmp3_shadow1;
    uint16_T xcmp4_shadow1;
    uint16_T xcmp5_shadow1;
    uint16_T xcmp6_shadow1;
    uint16_T xcmp7_shadow1;
    uint16_T xcmp8_shadow1;
    uint16_T xcmp1_shadow2;
    uint16_T xcmp2_shadow2;
    uint16_T xcmp3_shadow2;
    uint16_T xcmp4_shadow2;
    uint16_T xcmp5_shadow2;
    uint16_T xcmp6_shadow2;
    uint16_T xcmp7_shadow2;
    uint16_T xcmp8_shadow2;
    uint16_T xcmp1_shadow3;
    uint16_T xcmp2_shadow3;
    uint16_T xcmp3_shadow3;
    uint16_T xcmp4_shadow3;
    uint16_T xcmp5_shadow3;
    uint16_T xcmp6_shadow3;
    uint16_T xcmp7_shadow3;
    uint16_T xcmp8_shadow3;
    uint16_T xtbprd_active;
    uint16_T xtbprd_shadow1;
    uint16_T xtbprd_shadow2;
    uint16_T xtbprd_shadow3;
    uint16_T xmin_active;
    uint16_T xmax_active;
    uint16_T xmin_shadow1;
    uint16_T xmax_shadow1;
    uint16_T xmin_shadow2;
    uint16_T xmax_shadow2;
    uint16_T xmin_shadow3;
    uint16_T xmax_shadow3;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp1_active;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp2_active;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp3_active;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp4_active;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp5_active;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp6_active;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp7_active;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp8_active;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp5_active;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp6_active;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp7_active;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp8_active;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp1_shadow1;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp2_shadow1;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp3_shadow1;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp4_shadow1;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp5_shadow1;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp6_shadow1;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp7_shadow1;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp8_shadow1;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp5_shadow1;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp6_shadow1;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp7_shadow1;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp8_shadow1;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp1_shadow2;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp2_shadow2;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp3_shadow2;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp4_shadow2;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp5_shadow2;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp6_shadow2;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp7_shadow2;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp8_shadow2;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp5_shadow2;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp6_shadow2;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp7_shadow2;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp8_shadow2;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp1_shadow3;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp2_shadow3;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp3_shadow3;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp4_shadow3;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp5_shadow3;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp6_shadow3;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp7_shadow3;
    EPWM_ActionQualifierOutput epwmxa_tbctr_xcmp8_shadow3;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp5_shadow3;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp6_shadow3;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp7_shadow3;
    EPWM_ActionQualifierOutput epwmxb_tbctr_xcmp8_shadow3;

}XCMPStruct;

typedef struct{

    uint32_T base;
    EPWM_DiodeEmulationMode de_mode;
    uint8_T delay;
    EPWM_DiodeEmulationTripSource decompsel_tripl;
    EPWM_DiodeEmulationTripSource decompsel_triph;
    uint32_T PWMA_Signal_DE_Mode;
    EPWM_DiodeEmulationSignal Trip_ChannelA;
    uint32_T PWMB_Signal_DE_Mode;
    EPWM_DiodeEmulationSignal Trip_ChannelB;
    uint16_T de_monitor_threshold;
    uint8_T dec_step_size;
    uint8_T inc_step_size;
    boolean_T Enable_DE_Mode;
    boolean_T bypass_de_pwm;
    boolean_T Force_DEACTIVE;
    boolean_T Enable_Trip_Monitor;

}DiodeEmulation_Struct;

typedef struct{

    uint32_T base;
    boolean_T enable_MDLA;
    uint32_T Ref_signal_MDLA;
    uint32_T Invert_RefSignal_BlockA;
    uint32_T Delay_PWMA;
    uint32_T Blocking_signal_PWMA;
    uint32_T Blocking_signal_AND_OR_PWMA;
    boolean_T Enable_MDLB;
    uint32_T Ref_signal_MDLB;
    uint32_T Invert_Ref_signal_BlockB;
    uint32_T Delay_PWMB;
    uint32_T Blocking_signal_PWMB;
    uint32_T Blocking_signal_AND_OR_PWMB;

}MinimumDeadband_Struct;

typedef struct{

    uint32_T base;
    boolean_T enable_iclA;
    uint32_T IN3_BlockA;
    uint32_T BlockA000;
    uint32_T BlockA001;
    uint32_T BlockA010;
    uint32_T BlockA011;
    uint32_T BlockA100;
    uint32_T BlockA101;
    uint32_T BlockA110;
    uint32_T BlockA111;
    boolean_T enable_iclB;
    uint32_T IN3_blockB;
    uint32_T BlockB000;
    uint32_T BlockB001;
    uint32_T BlockB010;
    uint32_T BlockB011;
    uint32_T BlockB100;
    uint32_T BlockB101;
    uint32_T BlockB110;
    uint32_T BlockB111;

}IllegalComboLogic_Struct;

typedef struct{

    uint32_T base;
    uint32_T instance;
    boolean_T EnableGlobalShadowtoActiveLoad;
    EPWM_GlobalLoadTrigger GlobalLoadPulseSelection;
    uint16_T GlobalLoadStrobePeriod;
    boolean_T EnableOneShot;
    boolean_T EnableReloadOneShotMode;
    boolean_T EnableForceLoadEvent;
    EPWM_CurrentLink CurrentLink;

}GlobalLoad_Struct;

typedef struct{
    uint32_T base;
    EPWM_TimeBaseCountMode counterMode;
    boolean_T phaseShiftLoadEnable;
    uint16_T phaseCount;
    uint16_T HighResolutionCMPA;
    uint16_T HighResolutionCMPB;
    boolean_T Enable_HRPWMSupport;
    HRPWM_MEPEdgeMode ChannelAEdgeMode;
    HRPWM_MEPEdgeMode ChannelBEdgeMode;
    HRPWM_MEPCtrlMode ControlModeChannelA;
    HRPWM_MEPCtrlMode ControlModeChannelB;
    uint16_T hrPhaseCount;
    boolean_T HighResolutionPhaseEnable;
    boolean_T Enable_HRPWMHighResolutionPeriodLoad;
    uint16_T hrPeriodCount;
    boolean_T Enable_AutomaticHRMSTEPScaling;
    boolean_T Enable_SFOLibrary;
    boolean_T Enable_XCMP;
    uint16_T shadow_level;

}EPWMStepStruct;

typedef struct{
    uint32_T base;
}EPWMReleaseStruct;

extern void
epwm_timebase_setup(TimeBaseStruct *ptr);
extern void
epwm_counter_compare_setup(CounterCompareStruct *ptr);
extern void
epwm_action_qualifier_setup(ActionQualifierStruct *ptr);
extern void
epwm_trip_zone_setup(TripZoneStruct *ptr);
extern void
epwm_digital_compare_setup(DigitalCompareStruct *ptr);
extern void
epwm_deadband_setup(DeadBandStruct *ptr);
extern void
epwm_chopper_setup(ChopperStruct *ptr);
extern void
epwm_event_trigger_setup(EventTriggerStruct *ptr);
extern void
epwm_hrpwm_setup(HRPWMStruct *ptr);
extern void
epwm_xcmp_setup(XCMPStruct *ptr);
extern void
epwm_diode_emulation_setup(DiodeEmulation_Struct *ptr);
extern void
epwm_minimum_deadband_setup(MinimumDeadband_Struct *ptr);
extern void
epwm_illegal_combo_logic_setup(IllegalComboLogic_Struct *ptr);
extern void
epwm_global_load_setup(GlobalLoad_Struct *ptr);
extern void
epwm_step(EPWMStepStruct *ptr);
extern void
epwm_release(void *ptr);

#endif