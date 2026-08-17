classdef EPWM_Core_Base < matlab.System & coder.ExternalDependency
    % EPWM_Core_Base  Abstract base class shared by all EPWM device Core System Objects.
    %
    % ROLE
    % ====
    % Contains ALL common properties (p_xxx cache), unpackParams(), setupImpl(),
    % stepImpl(), releaseImpl() and shared System Object framework methods.
    % Device-specific subclasses only override getDeviceName(), hasMDL_ICL_GL(),
    % getIconImpl(), getDescriptiveName(), and getHeaderImpl().
    %
    % SUBCLASSES
    % ==========
    % EPWM_AM263PX_Core  - AM263PX (MDL+ICL+GL enabled)
    % EPWM_AM261X_Core   - AM261X  (MDL+ICL+GL enabled)
    % EPWM_AM263X_Core   - AM263X  (MDL+ICL+GL disabled)
    %
    % See also: EPWM_EncodeParams, EPWM_EncodeParams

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

    properties (Nontunable)
        EncodedParams (1,:) char = ''          % Comma-separated encoded parameter string
        SpecifyTimerPeriod  (1,:) char = 'Specify Via Dialog Box'
        SpecifyCMPAVia      (1,:) char = 'Specify Via Dialog Box'
        SpecifyCMPBVia      (1,:) char = 'Specify Via Dialog Box'
        SpecifyCMPCVia      (1,:) char = 'Specify Via Dialog Box'
        SpecifyCMPDVia      (1,:) char = 'Specify Via Dialog Box'
        SpecifyXCMPActive   (1,:) char = 'Specify via Dialog Box'
        SpecifyXCMPShadow1  (1,:) char = 'Specify via Dialog Box'
        SpecifyXCMPShadow2  (1,:) char = 'Specify via Dialog Box'
        SpecifyXCMPShadow3  (1,:) char = 'Specify via Dialog Box'
    end

    properties (Access = private)
        baseaddr       = 0;
        module_instance = 0;
        % Time Base
        p_Timer_Period = uint32(0); p_Timer_Initial_Period = uint32(0);
        p_ePWMModule = uint16(0); p_EmulationMode = uint16(0);
        p_TBCLK = uint16(0); p_HSPCLKDIV = uint16(0);
        p_SpecifyTimerPeriod = uint16(0); p_ePWMLink = uint16(0);
        p_Enable_TB_GL_Mode = false; p_GlobalRegisterLoad = uint16(1);
        p_PeriodLoadMode = uint16(0); p_PeriodLoadEvent = uint16(0);
        p_CounterMode = uint16(0); p_CounterInitialValue = uint16(0);
        p_Phase_Shift_Load_En = false; p_Phase_Shift_Value = uint16(0);
        p_SyncInPulseSrc = uint16(0); p_SW_Force_SyncOut = false;
        p_Ctr_Zero_SyncOut = false; p_Ctr_CMPB_SyncOut = false;
        p_Ctr_CMPC_SyncOut = false; p_Ctr_CMPD_SyncOut = false;
        p_DCA_Evt1_Sync = false; p_DCB_Evt1_Sync = false;
        p_OneShotTrigger = uint16(0);
        % Counter Compare
        p_CMPAValue = uint32(0); p_CMPA_Initial = uint32(0);
        p_SpecifyCMPAVia = uint16(0); p_CounterCMPAModule = uint16(0);
        p_En_GL_CMPA = false; p_GL_Reg_CMPA = uint16(2);
        p_En_Shadow_CMPA = true; p_SHDWAMODE = uint16(0);
        p_En_Link_CMPA = false; p_ePWMLinkCMPA = uint16(0);
        p_CMPBValue = uint32(0); p_CMPB_Initial = uint32(0);
        p_SpecifyCMPBVia = uint16(0); p_CounterCMPBModule = uint16(4);
        p_En_GL_CMPB = false; p_GL_Reg_CMPB = uint16(4);
        p_En_Shadow_CMPB = true; p_SHDWBMODE = uint16(0);
        p_En_Link_CMPB = false; p_ePWMLinkCMPB = uint16(0);
        p_CMPCValue = uint32(0); p_CMPC_Initial = uint32(0);
        p_SpecifyCMPCVia = uint16(0); p_CounterCMPCModule = uint16(10);
        p_En_GL_CMPC = false; p_GL_Reg_CMPC = uint16(8);
        p_En_Shadow_CMPC = true; p_SHDWCMODE = uint16(0);
        p_En_Link_CMPC = false; p_ePWMLinkCMPC = uint16(0);
        p_CMPDValue = uint32(0); p_CMPD_Initial = uint32(0);
        p_SpecifyCMPDVia = uint16(0); p_CounterCMPDModule = uint16(14);
        p_En_GL_CMPD = false; p_GL_Reg_CMPD = uint16(16);
        p_En_Shadow_CMPD = true; p_SHDWDMODE = uint16(0);
        p_En_Link_CMPD = false; p_ePWMLinkCMPD = uint16(0);
        % Action Qualifier
        p_En_SW_Force_GL = false; p_ContSWForce_GL_Reg = uint16(1024);
        p_SW_Force_Shadow = uint16(0); p_T1TriggerSource = uint16(0);
        p_T2TriggerSource = uint16(0); p_AQ_ModuleA = uint16(0);
        p_En_XA_GL = false; p_XA_GL_Reg = uint16(256);
        p_En_XA_Shadow = false; p_XA_ShadowLoadEv = uint16(0);
        p_XA_OneTimeSWForce = uint16(0); p_XA_ContSWForce = uint16(0);
        p_XA_TbctrZero = uint16(0); p_XA_TbctrPrd = uint16(0);
        p_XA_TbctrCMPAUp = uint16(0); p_XA_TbctrCMPADown = uint16(0);
        p_XA_TbctrCMPBUp = uint16(0); p_XA_TbctrCMPBDown = uint16(0);
        p_XA_T1Up = uint16(0); p_XA_T1Down = uint16(0);
        p_XA_T2Up = uint16(0); p_XA_T2Down = uint16(0);
        p_AQ_ModuleB = uint16(2); p_En_XB_GL = false;
        p_XB_GL_Reg = uint16(512); p_En_XB_Shadow = false;
        p_XB_ShadowLoadEv = uint16(0); p_XB_OneTimeSWForce = uint16(0);
        p_XB_ContSWForce = uint16(0); p_XB_TbctrZero = uint16(0);
        p_XB_TbctrPrd = uint16(0); p_XB_TbctrCMPAUp = uint16(0);
        p_XB_TbctrCMPADown = uint16(0); p_XB_TbctrCMPBUp = uint16(0);
        p_XB_TbctrCMPBDown = uint16(0); p_XB_T1Up = uint16(0);
        p_XB_T1Down = uint16(0); p_XB_T2Up = uint16(0); p_XB_T2Down = uint16(0);
        % Trip Zone
        p_Adv_TZ = false; p_TZAEvent = uint16(0); p_TZBEvent = uint16(0);
        p_DCAEVT1Event = uint16(0); p_DCAEVT2Event = uint16(0);
        p_DCBEVT1Event = uint16(0); p_DCBEVT2Event = uint16(0);
        p_TZBD = uint16(0); p_TZBU = uint16(0);
        p_TZAD = uint16(0); p_TZAU = uint16(0);
        p_DCAEVT1U = uint16(0); p_DCAEVT1D = uint16(0);
        p_DCAEVT2U = uint16(0); p_DCAEVT2D = uint16(0);
        p_DCBEVT1U = uint16(0); p_DCBEVT1D = uint16(0);
        p_DCBEVT2U = uint16(0); p_DCBEVT2D = uint16(0);
        p_OS_TZ1 = false; p_OS_TZ2 = false; p_OS_TZ3 = false;
        p_OS_TZ4 = false; p_OS_TZ5 = false; p_OS_TZ6 = false;
        p_OS_DCAEVT1 = false; p_OS_DCBEVT1 = false;
        p_CBC_TZ1 = false; p_CBC_TZ2 = false; p_CBC_TZ3 = false;
        p_CBC_TZ4 = false; p_CBC_TZ5 = false; p_CBC_TZ6 = false;
        p_CBC_DCAEVT2 = false; p_CBC_DCBEVT2 = false;
        p_CBCLatchClear = uint16(0);
        p_TZ_CBC_Int = false; p_TZ_OS_Int = false;
        p_DCAEVT1_Int = false; p_DCAEVT2_Int = false;
        p_DCBEVT1_Int = false; p_DCBEVT2_Int = false;
        % Digital Compare
        p_DCAHigh = uint16(0); p_DCALow = uint16(0);
        p_DC1A_Cond = uint16(0); p_DC2A_Cond = uint16(0);
        p_ADC_SOC_DCAEVT1 = false; p_SYNC_DCAEVT1 = false;
        p_SynchDCAEVT1 = uint16(0); p_SigSrcDCAEVT1 = uint16(0);
        p_CBCLatchDCAEVT1 = uint16(0); p_CBCClearDCAEVT1 = uint16(0);
        p_SynchDCAEVT2 = uint16(0); p_SigSrcDCAEVT2 = uint16(0);
        p_CBCLatchDCAEVT2 = uint16(0); p_CBCClearDCAEVT2 = uint16(0);
        p_DCBHigh = uint16(0); p_DCBLow = uint16(0);
        p_DC1B_Cond = uint16(0); p_DC2B_Cond = uint16(0);
        p_ADC_SOC_DCBEVT1 = false; p_SYNC_DCBEVT1 = false;
        p_SynchDCBEVT1 = uint16(0); p_SigSrcDCBEVT1 = uint16(0);
        p_CBCLatchDCBEVT1 = uint16(0); p_CBCClearDCBEVT1 = uint16(0);
        p_SynchDCBEVT2 = uint16(0); p_SigSrcDCBEVT2 = uint16(0);
        p_CBCLatchDCBEVT2 = uint16(0); p_CBCClearDCBEVT2 = uint16(0);
        p_DCFilter_Src = uint16(0); p_En_BW = false;
        p_BW_StartEv = uint16(0);
        p_BW_Mix_Zero = false; p_BW_Mix_Prd = false;
        p_BW_Mix_CMPAInc = false; p_BW_Mix_CMPADec = false;
        p_BW_Mix_CMPBInc = false; p_BW_Mix_CMPBDec = false;
        p_BW_Mix_CMPCInc = false; p_BW_Mix_CMPCDec = false;
        p_BW_Mix_CMPDInc = false; p_BW_Mix_CMPDDec = false;
        p_BW_Offset = uint16(0); p_BW_Length = uint16(0); p_Invert_BW = false;
        p_En_DC_Capt = false; p_En_DC_Capt_Shad = false; p_DC_Capt_Ev = uint16(0);
        p_En_EdgeFilter = false; p_EdgeFilterMode = uint16(0); p_EdgeFilterCount = uint16(0);
        p_En_EF_ValCapt = false; p_EF_CaptSig = uint16(0);
        p_Start_ValCapt = false; p_StartValCapt = uint16(0); p_StopValCapt = uint16(0);
        p_Sel_Delayed_EF = false; p_SW_ValDelay = uint16(0); p_ValDelayDiv = uint16(0);
        p_En_EvDet = false; p_Capt_Input = uint16(0);
        p_Invert_Capt = uint8(0); p_Capt_Gate = uint16(0); p_Capt_GatePol = uint8(0);
        p_DCAHigh_CombTrip = uint32(0); p_DCALow_CombTrip = uint32(0);
        p_DCBHigh_CombTrip = uint32(0); p_DCBLow_CombTrip = uint32(0);
        p_Capt_In_CombTrip = uint32(0); p_Capt_Gate_CombTrip = uint32(0);
        % Dead Band
        p_RED_Input = uint16(0); p_FED_Input = uint16(0);
        p_RED_Polarity = uint16(0); p_FED_Polarity = uint16(0);
        p_En_RED = false; p_RED_Value = uint16(0);
        p_En_FED = false; p_FED_Value = uint16(0);
        p_Swap_XA = false; p_Swap_XB = false;
        p_En_DB_GL = false; p_DB_GL_Reg = uint16(32);
        p_En_DB_Shad = false; p_DB_ShadMode = uint16(0);
        p_En_RED_GL = false; p_RED_GL_Reg = uint16(64);
        p_En_RED_Shad = false; p_RED_ShadEv = uint16(0);
        p_En_FED_GL = false; p_FED_GL_Reg = uint16(128);
        p_En_FED_Shad = false; p_FED_ShadEv = uint16(0);
        p_DB_ClkRate = uint16(0);
        % Chopper
        p_Use_Chopper = false; p_Chop_Duty = uint16(0);
        p_Chop_Freq = uint16(0); p_Chop_Pulse = uint16(0);
        % Event Trigger
        p_En_Int = false; p_Int_EvSrc = uint16(0);
        p_Int_Mix_Zero = false; p_Int_Mix_Prd = false;
        p_Int_Mix_CMPAInc = false; p_Int_Mix_CMPADec = false;
        p_Int_Mix_CMPBInc = false; p_Int_Mix_CMPBDec = false;
        p_Int_Mix_CMPCInc = false; p_Int_Mix_CMPCDec = false;
        p_Int_Mix_CMPDInc = false; p_Int_Mix_CMPDDec = false;
        p_Int_Mix_DCxEVT1 = false; p_Int_EvCount = uint16(0);
        p_En_Int_EvCountInit = false; p_Int_EvCountInit = uint16(0);
        p_En_SOCA = false; p_SOCA_Src = uint16(0);
        p_SOCA_Mix_Zero = false; p_SOCA_Mix_Prd = false;
        p_SOCA_Mix_CMPAInc = false; p_SOCA_Mix_CMPADec = false;
        p_SOCA_Mix_CMPBInc = false; p_SOCA_Mix_CMPBDec = false;
        p_SOCA_Mix_CMPCInc = false; p_SOCA_Mix_CMPCDec = false;
        p_SOCA_Mix_CMPDInc = false; p_SOCA_Mix_CMPDDec = false;
        p_SOCA_Mix_DCxEVT1 = false; p_SOCA_EvCount = uint16(0);
        p_En_SOCA_EvCountInit = false; p_SOCA_EvCountInit = uint16(0);
        p_Force_SOCA = false;
        p_En_SOCB = false; p_SOCB_Src = uint16(0);
        p_SOCB_Mix_Zero = false; p_SOCB_Mix_Prd = false;
        p_SOCB_Mix_CMPAInc = false; p_SOCB_Mix_CMPADec = false;
        p_SOCB_Mix_CMPBInc = false; p_SOCB_Mix_CMPBDec = false;
        p_SOCB_Mix_CMPCInc = false; p_SOCB_Mix_CMPCDec = false;
        p_SOCB_Mix_CMPDInc = false; p_SOCB_Mix_CMPDDec = false;
        p_SOCB_Mix_DCxEVT1 = false; p_SOCB_EvCount = uint16(0);
        p_En_SOCB_EvCountInit = false; p_SOCB_EvCountInit = uint16(0);
        p_Force_SOCB = false;
        % HRPWM
        p_En_HRPWM = false; p_En_Auto_HRMSTEP = false;
        p_CtrlModeA = uint16(0); p_CtrlModeB = uint16(0);
        p_HR_Phase = uint16(0); p_HRPWM_SyncSrc = uint16(0);
        p_HR_Phase_En = false; p_ChA_EdgeMode = uint16(0);
        p_HR_CMPA = uint16(1); p_CMPA_HR_LoadEv = uint16(0);
        p_ChB_EdgeMode = uint16(0); p_HR_CMPB = uint16(1);
        p_CMPB_HR_LoadEv = uint16(0); p_En_HR_Period = false;
        p_HR_Period = uint16(0); p_DB_EdgeMode = uint16(0);
        p_HR_RED = uint16(0); p_RED_HR_LoadEv = uint16(0);
        p_Swap_AB = false; p_XB_OutSel = uint16(0);
        p_HR_FED = uint16(0); p_FED_HR_LoadEv = uint16(0);
        p_En_SFO = false; p_MEP_Scale = int16(0);
        % XCMP
        p_En_XCMP = false; p_En_Split_XCMP = false;
        p_Alloc_XCMP_CMPA = uint16(0); p_Alloc_XCMP_CMPB = uint16(5);
        p_Specify_Active = uint16(0); p_Specify_Shdw1 = uint16(0);
        p_Specify_Shdw2 = uint16(0); p_Specify_Shdw3 = uint16(0);
        p_XCMP1_Active = uint32(0); p_XCMP2_Active = uint32(0);
        p_XCMP3_Active = uint32(0); p_XCMP4_Active = uint32(0);
        p_XCMP5_Active = uint32(0); p_XCMP6_Active = uint32(0);
        p_XCMP7_Active = uint32(0); p_XCMP8_Active = uint32(0);
        p_XCMP1_Active_Init = uint32(0); p_XCMP2_Active_Init = uint32(0);
        p_XCMP3_Active_Init = uint32(0); p_XCMP4_Active_Init = uint32(0);
        p_XCMP5_Active_Init = uint32(0); p_XCMP6_Active_Init = uint32(0);
        p_XCMP7_Active_Init = uint32(0); p_XCMP8_Active_Init = uint32(0);
        p_XCMP1_Shdw1 = uint32(0); p_XCMP2_Shdw1 = uint32(0);
        p_XCMP3_Shdw1 = uint32(0); p_XCMP4_Shdw1 = uint32(0);
        p_XCMP5_Shdw1 = uint32(0); p_XCMP6_Shdw1 = uint32(0);
        p_XCMP7_Shdw1 = uint32(0); p_XCMP8_Shdw1 = uint32(0);
        p_XCMP1_Shdw1_Init = uint32(0); p_XCMP2_Shdw1_Init = uint32(0);
        p_XCMP3_Shdw1_Init = uint32(0); p_XCMP4_Shdw1_Init = uint32(0);
        p_XCMP5_Shdw1_Init = uint32(0); p_XCMP6_Shdw1_Init = uint32(0);
        p_XCMP7_Shdw1_Init = uint32(0); p_XCMP8_Shdw1_Init = uint32(0);
        p_XCMP1_Shdw2 = uint32(0); p_XCMP2_Shdw2 = uint32(0);
        p_XCMP3_Shdw2 = uint32(0); p_XCMP4_Shdw2 = uint32(0);
        p_XCMP5_Shdw2 = uint32(0); p_XCMP6_Shdw2 = uint32(0);
        p_XCMP7_Shdw2 = uint32(0); p_XCMP8_Shdw2 = uint32(0);
        p_XCMP1_Shdw2_Init = uint32(0); p_XCMP2_Shdw2_Init = uint32(0);
        p_XCMP3_Shdw2_Init = uint32(0); p_XCMP4_Shdw2_Init = uint32(0);
        p_XCMP5_Shdw2_Init = uint32(0); p_XCMP6_Shdw2_Init = uint32(0);
        p_XCMP7_Shdw2_Init = uint32(0); p_XCMP8_Shdw2_Init = uint32(0);
        p_XCMP1_Shdw3 = uint32(0); p_XCMP2_Shdw3 = uint32(0);
        p_XCMP3_Shdw3 = uint32(0); p_XCMP4_Shdw3 = uint32(0);
        p_XCMP5_Shdw3 = uint32(0); p_XCMP6_Shdw3 = uint32(0);
        p_XCMP7_Shdw3 = uint32(0); p_XCMP8_Shdw3 = uint32(0);
        p_XCMP1_Shdw3_Init = uint32(0); p_XCMP2_Shdw3_Init = uint32(0);
        p_XCMP3_Shdw3_Init = uint32(0); p_XCMP4_Shdw3_Init = uint32(0);
        p_XCMP5_Shdw3_Init = uint32(0); p_XCMP6_Shdw3_Init = uint32(0);
        p_XCMP7_Shdw3_Init = uint32(0); p_XCMP8_Shdw3_Init = uint32(0);
        p_AQ_XA_XCMP1_Act = uint16(0); p_AQ_XA_XCMP2_Act = uint16(0);
        p_AQ_XA_XCMP3_Act = uint16(0); p_AQ_XA_XCMP4_Act = uint16(0);
        p_AQ_XA_XCMP5_Act = uint16(0); p_AQ_XA_XCMP6_Act = uint16(0);
        p_AQ_XA_XCMP7_Act = uint16(0); p_AQ_XA_XCMP8_Act = uint16(0);
        p_AQ_XB_XCMP5_Act = uint16(0); p_AQ_XB_XCMP6_Act = uint16(0);
        p_AQ_XB_XCMP7_Act = uint16(0); p_AQ_XB_XCMP8_Act = uint16(0);
        p_AQ_XA_XCMP1_S1 = uint16(0); p_AQ_XA_XCMP2_S1 = uint16(0);
        p_AQ_XA_XCMP3_S1 = uint16(0); p_AQ_XA_XCMP4_S1 = uint16(0);
        p_AQ_XA_XCMP5_S1 = uint16(0); p_AQ_XA_XCMP6_S1 = uint16(0);
        p_AQ_XA_XCMP7_S1 = uint16(0); p_AQ_XA_XCMP8_S1 = uint16(0);
        p_AQ_XB_XCMP5_S1 = uint16(0); p_AQ_XB_XCMP6_S1 = uint16(0);
        p_AQ_XB_XCMP7_S1 = uint16(0); p_AQ_XB_XCMP8_S1 = uint16(0);
        p_AQ_XA_XCMP1_S2 = uint16(0); p_AQ_XA_XCMP2_S2 = uint16(0);
        p_AQ_XA_XCMP3_S2 = uint16(0); p_AQ_XA_XCMP4_S2 = uint16(0);
        p_AQ_XA_XCMP5_S2 = uint16(0); p_AQ_XA_XCMP6_S2 = uint16(0);
        p_AQ_XA_XCMP7_S2 = uint16(0); p_AQ_XA_XCMP8_S2 = uint16(0);
        p_AQ_XB_XCMP5_S2 = uint16(0); p_AQ_XB_XCMP6_S2 = uint16(0);
        p_AQ_XB_XCMP7_S2 = uint16(0); p_AQ_XB_XCMP8_S2 = uint16(0);
        p_AQ_XA_XCMP1_S3 = uint16(0); p_AQ_XA_XCMP2_S3 = uint16(0);
        p_AQ_XA_XCMP3_S3 = uint16(0); p_AQ_XA_XCMP4_S3 = uint16(0);
        p_AQ_XA_XCMP5_S3 = uint16(0); p_AQ_XA_XCMP6_S3 = uint16(0);
        p_AQ_XA_XCMP7_S3 = uint16(0); p_AQ_XA_XCMP8_S3 = uint16(0);
        p_AQ_XB_XCMP5_S3 = uint16(0); p_AQ_XB_XCMP6_S3 = uint16(0);
        p_AQ_XB_XCMP7_S3 = uint16(0); p_AQ_XB_XCMP8_S3 = uint16(0);
        p_XMIN_Active = uint32(0); p_XMAX_Active = uint32(0);
        p_XMIN_Shdw1 = uint32(0); p_XMAX_Shdw1 = uint32(0);
        p_XMIN_Shdw2 = uint32(0); p_XMAX_Shdw2 = uint32(0);
        p_XMIN_Shdw3 = uint32(0); p_XMAX_Shdw3 = uint32(0);
        p_XTBPRD_Active = uint32(0); p_XTBPRD_Shdw1 = uint32(0);
        p_XTBPRD_Shdw2 = uint32(0); p_XTBPRD_Shdw3 = uint32(0);
        p_Load_Mode = uint16(0); p_Shadow_Level = uint16(0);
        p_Shdw_Load_Once = uint16(0); p_Rpt_Cnt_Shdw2 = uint16(0);
        p_Rpt_Cnt_Shdw3 = uint16(0);
        % Diode Emulation
        p_En_DE = false; p_DE_Mode = uint16(0); p_DE_Delay = uint8(0);
        p_TRIPH = uint16(0); p_TRIPL = uint16(0);
        p_PWMA_DE_Mode = uint16(0); p_Trip_ChA = uint16(0);
        p_PWMB_DE_Mode = uint16(0); p_Trip_ChB = uint16(0);
        p_Bypass_DE = false; p_Force_DEACTIVE = false;
        p_En_Trip_Mon = false; p_DE_Mon_Thresh = uint16(0);
        p_Dec_Step = uint8(0); p_Inc_Step = uint8(0);
        % MDL (AM263PX/AM261X only)
        p_En_MDLA = false; p_Ref_MDLA = uint32(0);
        p_Inv_Ref_A = uint32(0); p_Delay_PWMA = uint32(0);
        p_Block_PWMA = uint32(0); p_Block_AND_OR_PWMA = uint32(0);
        p_En_MDLB = false; p_Ref_MDLB = uint32(0);
        p_Inv_Ref_B = uint32(0); p_Delay_PWMB = uint32(0);
        p_Block_PWMB = uint32(0); p_Block_AND_OR_PWMB = uint32(0);
        % ICL (AM263PX/AM261X only)
        p_En_ICLA = false; p_IN3_A = uint32(0); p_BlockA_LUT = uint32(0);
        p_En_ICLB = false; p_IN3_B = uint32(0); p_BlockB_LUT = uint32(0);
        % Global Load (AM263PX/AM261X only)
        p_En_GL = false; p_GL_PulseSel = uint16(0);
        p_GL_StrobePer = uint16(0); p_En_OneShot = false;
        p_En_Reload_OS = false; p_Force_Load = false;
        p_GL_PWM_Link = uint16(0);
    end
    methods (Access = private)
        function unpackParams(obj)
            % unpackParams  Decode EncodedParams string into private p_xxx properties.
            %
            % Called from setupImpl() during simulation (not code generation).
            % Splits the comma-separated string built by EPWM_EncodeParams
            % and assigns each numeric value to the matching p_xxx property.
            %
            % IMPORTANT: The index order here MUST exactly match the vals[]
            % array order in EPWM_EncodeParams.m. If a parameter is added
            % or reordered in MaskInit, the corresponding assignment here must
            % be updated to match, otherwise values will be misassigned.
            %
            % coder.extrinsic causes str2double/strsplit to execute in MATLAB
            % at code-generation time (not emitted as C calls). coder.const
            % then folds the decoded vector into compile-time constants so
            % every p_xxx assignment becomes a literal in the generated C -
            % identical to the PWM.m pattern: coder.const(getParameterFromApp(...)).
            coder.extrinsic('str2double', 'strsplit');
            if isempty(obj.EncodedParams)
                return;
            end
            v = coder.const(str2double(strsplit(obj.EncodedParams, ',')));
            i = 1;

            % --- Time Base ---
            obj.p_ePWMModule          = uint16(v(i)); i=i+1;
            obj.p_Timer_Period        = uint32(v(i)); i=i+1;
            obj.p_Timer_Initial_Period= uint32(v(i)); i=i+1;
            obj.p_SpecifyTimerPeriod  = uint16(v(i)); i=i+1;
            obj.p_EmulationMode       = uint16(v(i)); i=i+1;
            obj.p_TBCLK               = uint16(v(i)); i=i+1;
            obj.p_HSPCLKDIV           = uint16(v(i)); i=i+1;
            obj.p_ePWMLink            = uint16(v(i)); i=i+1;
            obj.p_Enable_TB_GL_Mode   = logical(v(i)); i=i+1;
            obj.p_PeriodLoadMode      = uint16(v(i)); i=i+1;
            obj.p_PeriodLoadEvent     = uint16(v(i)); i=i+1;
            obj.p_CounterMode         = uint16(v(i)); i=i+1;
            obj.p_CounterInitialValue = uint16(v(i)); i=i+1;
            obj.p_Phase_Shift_Load_En = logical(v(i)); i=i+1;
            obj.p_Phase_Shift_Value   = uint16(v(i)); i=i+1;
            obj.p_SyncInPulseSrc      = uint16(v(i)); i=i+1;
            obj.p_SW_Force_SyncOut    = logical(v(i)); i=i+1;
            obj.p_Ctr_Zero_SyncOut    = logical(v(i)); i=i+1;
            obj.p_Ctr_CMPB_SyncOut    = logical(v(i)); i=i+1;
            obj.p_Ctr_CMPC_SyncOut    = logical(v(i)); i=i+1;
            obj.p_Ctr_CMPD_SyncOut    = logical(v(i)); i=i+1;
            obj.p_DCA_Evt1_Sync       = logical(v(i)); i=i+1;
            obj.p_DCB_Evt1_Sync       = logical(v(i)); i=i+1;
            obj.p_OneShotTrigger      = uint16(v(i)); i=i+1;

            % --- Counter Compare ---
            obj.p_CMPAValue        = uint32(v(i)); i=i+1;
            obj.p_CMPA_Initial     = uint32(v(i)); i=i+1;
            obj.p_SpecifyCMPAVia   = uint16(v(i)); i=i+1;
            obj.p_CounterCMPAModule= uint16(v(i)); i=i+1;
            obj.p_En_GL_CMPA       = logical(v(i)); i=i+1;
            obj.p_En_Shadow_CMPA   = logical(v(i)); i=i+1;
            obj.p_SHDWAMODE        = uint16(v(i)); i=i+1;
            obj.p_En_Link_CMPA     = logical(v(i)); i=i+1;
            obj.p_ePWMLinkCMPA     = uint16(v(i)); i=i+1;

            obj.p_CMPBValue        = uint32(v(i)); i=i+1;
            obj.p_CMPB_Initial     = uint32(v(i)); i=i+1;
            obj.p_SpecifyCMPBVia   = uint16(v(i)); i=i+1;
            obj.p_CounterCMPBModule= uint16(v(i)); i=i+1;
            obj.p_En_GL_CMPB       = logical(v(i)); i=i+1;
            obj.p_En_Shadow_CMPB   = logical(v(i)); i=i+1;
            obj.p_SHDWBMODE        = uint16(v(i)); i=i+1;
            obj.p_En_Link_CMPB     = logical(v(i)); i=i+1;
            obj.p_ePWMLinkCMPB     = uint16(v(i)); i=i+1;

            obj.p_CMPCValue        = uint32(v(i)); i=i+1;
            obj.p_CMPC_Initial     = uint32(v(i)); i=i+1;
            obj.p_SpecifyCMPCVia   = uint16(v(i)); i=i+1;
            obj.p_CounterCMPCModule= uint16(v(i)); i=i+1;
            obj.p_En_GL_CMPC       = logical(v(i)); i=i+1;
            obj.p_En_Shadow_CMPC   = logical(v(i)); i=i+1;
            obj.p_SHDWCMODE        = uint16(v(i)); i=i+1;
            obj.p_En_Link_CMPC     = logical(v(i)); i=i+1;
            obj.p_ePWMLinkCMPC     = uint16(v(i)); i=i+1;

            obj.p_CMPDValue        = uint32(v(i)); i=i+1;
            obj.p_CMPD_Initial     = uint32(v(i)); i=i+1;
            obj.p_SpecifyCMPDVia   = uint16(v(i)); i=i+1;
            obj.p_CounterCMPDModule= uint16(v(i)); i=i+1;
            obj.p_En_GL_CMPD       = logical(v(i)); i=i+1;
            obj.p_En_Shadow_CMPD   = logical(v(i)); i=i+1;
            obj.p_SHDWDMODE        = uint16(v(i)); i=i+1;
            obj.p_En_Link_CMPD     = logical(v(i)); i=i+1;
            obj.p_ePWMLinkCMPD     = uint16(v(i)); i=i+1;

            % --- Action Qualifier ---
            obj.p_En_SW_Force_GL   = logical(v(i)); i=i+1;
            obj.p_SW_Force_Shadow  = uint16(v(i)); i=i+1;
            obj.p_T1TriggerSource  = uint16(v(i)); i=i+1;
            obj.p_T2TriggerSource  = uint16(v(i)); i=i+1;
            obj.p_AQ_ModuleA       = uint16(v(i)); i=i+1;
            obj.p_En_XA_GL         = logical(v(i)); i=i+1;
            obj.p_En_XA_Shadow     = logical(v(i)); i=i+1;
            obj.p_XA_ShadowLoadEv  = uint16(v(i)); i=i+1;
            obj.p_XA_OneTimeSWForce= uint16(v(i)); i=i+1;
            obj.p_XA_ContSWForce   = uint16(v(i)); i=i+1;
            obj.p_XA_TbctrZero     = uint16(v(i)); i=i+1;
            obj.p_XA_TbctrPrd      = uint16(v(i)); i=i+1;
            obj.p_XA_TbctrCMPAUp   = uint16(v(i)); i=i+1;
            obj.p_XA_TbctrCMPADown = uint16(v(i)); i=i+1;
            obj.p_XA_TbctrCMPBUp   = uint16(v(i)); i=i+1;
            obj.p_XA_TbctrCMPBDown = uint16(v(i)); i=i+1;
            obj.p_XA_T1Up          = uint16(v(i)); i=i+1;
            obj.p_XA_T1Down        = uint16(v(i)); i=i+1;
            obj.p_XA_T2Up          = uint16(v(i)); i=i+1;
            obj.p_XA_T2Down        = uint16(v(i)); i=i+1;
            obj.p_AQ_ModuleB       = uint16(v(i)); i=i+1;
            obj.p_En_XB_GL         = logical(v(i)); i=i+1;
            obj.p_En_XB_Shadow     = logical(v(i)); i=i+1;
            obj.p_XB_ShadowLoadEv  = uint16(v(i)); i=i+1;
            obj.p_XB_OneTimeSWForce= uint16(v(i)); i=i+1;
            obj.p_XB_ContSWForce   = uint16(v(i)); i=i+1;
            obj.p_XB_TbctrZero     = uint16(v(i)); i=i+1;
            obj.p_XB_TbctrPrd      = uint16(v(i)); i=i+1;
            obj.p_XB_TbctrCMPAUp   = uint16(v(i)); i=i+1;
            obj.p_XB_TbctrCMPADown = uint16(v(i)); i=i+1;
            obj.p_XB_TbctrCMPBUp   = uint16(v(i)); i=i+1;
            obj.p_XB_TbctrCMPBDown = uint16(v(i)); i=i+1;
            obj.p_XB_T1Up          = uint16(v(i)); i=i+1;
            obj.p_XB_T1Down        = uint16(v(i)); i=i+1;
            obj.p_XB_T2Up          = uint16(v(i)); i=i+1;
            obj.p_XB_T2Down        = uint16(v(i)); i=i+1;

            % --- Trip Zone ---
            obj.p_Adv_TZ           = logical(v(i)); i=i+1;
            obj.p_TZAEvent         = uint16(v(i)); i=i+1;
            obj.p_TZBEvent         = uint16(v(i)); i=i+1;
            obj.p_DCAEVT1Event     = uint16(v(i)); i=i+1;
            obj.p_DCAEVT2Event     = uint16(v(i)); i=i+1;
            obj.p_DCBEVT1Event     = uint16(v(i)); i=i+1;
            obj.p_DCBEVT2Event     = uint16(v(i)); i=i+1;
            obj.p_TZBD             = uint16(v(i)); i=i+1;
            obj.p_TZBU             = uint16(v(i)); i=i+1;
            obj.p_TZAD             = uint16(v(i)); i=i+1;
            obj.p_TZAU             = uint16(v(i)); i=i+1;
            obj.p_DCAEVT1U         = uint16(v(i)); i=i+1;
            obj.p_DCAEVT1D         = uint16(v(i)); i=i+1;
            obj.p_DCAEVT2U         = uint16(v(i)); i=i+1;
            obj.p_DCAEVT2D         = uint16(v(i)); i=i+1;
            obj.p_DCBEVT1U         = uint16(v(i)); i=i+1;
            obj.p_DCBEVT1D         = uint16(v(i)); i=i+1;
            obj.p_DCBEVT2U         = uint16(v(i)); i=i+1;
            obj.p_DCBEVT2D         = uint16(v(i)); i=i+1;
            obj.p_OS_TZ1           = logical(v(i)); i=i+1;
            obj.p_OS_TZ2           = logical(v(i)); i=i+1;
            obj.p_OS_TZ3           = logical(v(i)); i=i+1;
            obj.p_OS_TZ4           = logical(v(i)); i=i+1;
            obj.p_OS_TZ5           = logical(v(i)); i=i+1;
            obj.p_OS_TZ6           = logical(v(i)); i=i+1;
            obj.p_OS_DCAEVT1       = logical(v(i)); i=i+1;
            obj.p_OS_DCBEVT1       = logical(v(i)); i=i+1;
            obj.p_CBC_TZ1          = logical(v(i)); i=i+1;
            obj.p_CBC_TZ2          = logical(v(i)); i=i+1;
            obj.p_CBC_TZ3          = logical(v(i)); i=i+1;
            obj.p_CBC_TZ4          = logical(v(i)); i=i+1;
            obj.p_CBC_TZ5          = logical(v(i)); i=i+1;
            obj.p_CBC_TZ6          = logical(v(i)); i=i+1;
            obj.p_CBC_DCAEVT2      = logical(v(i)); i=i+1;
            obj.p_CBC_DCBEVT2      = logical(v(i)); i=i+1;
            obj.p_CBCLatchClear    = uint16(v(i)); i=i+1;
            obj.p_TZ_CBC_Int       = logical(v(i)); i=i+1;
            obj.p_TZ_OS_Int        = logical(v(i)); i=i+1;
            obj.p_DCAEVT1_Int      = logical(v(i)); i=i+1;
            obj.p_DCAEVT2_Int      = logical(v(i)); i=i+1;
            obj.p_DCBEVT1_Int      = logical(v(i)); i=i+1;
            obj.p_DCBEVT2_Int      = logical(v(i)); i=i+1;

            % --- Digital Compare ---
            obj.p_DCAHigh          = uint16(v(i)); i=i+1;
            obj.p_DCALow           = uint16(v(i)); i=i+1;
            obj.p_DC1A_Cond        = uint16(v(i)); i=i+1;
            obj.p_DC2A_Cond        = uint16(v(i)); i=i+1;
            obj.p_ADC_SOC_DCAEVT1  = logical(v(i)); i=i+1;
            obj.p_SYNC_DCAEVT1     = logical(v(i)); i=i+1;
            obj.p_SynchDCAEVT1     = uint16(v(i)); i=i+1;
            obj.p_SigSrcDCAEVT1    = uint16(v(i)); i=i+1;
            obj.p_CBCLatchDCAEVT1  = uint16(v(i)); i=i+1;
            obj.p_CBCClearDCAEVT1  = uint16(v(i)); i=i+1;
            obj.p_SynchDCAEVT2     = uint16(v(i)); i=i+1;
            obj.p_SigSrcDCAEVT2    = uint16(v(i)); i=i+1;
            obj.p_CBCLatchDCAEVT2  = uint16(v(i)); i=i+1;
            obj.p_CBCClearDCAEVT2  = uint16(v(i)); i=i+1;
            obj.p_DCBHigh          = uint16(v(i)); i=i+1;
            obj.p_DCBLow           = uint16(v(i)); i=i+1;
            obj.p_DC1B_Cond        = uint16(v(i)); i=i+1;
            obj.p_DC2B_Cond        = uint16(v(i)); i=i+1;
            obj.p_ADC_SOC_DCBEVT1  = logical(v(i)); i=i+1;
            obj.p_SYNC_DCBEVT1     = logical(v(i)); i=i+1;
            obj.p_SynchDCBEVT1     = uint16(v(i)); i=i+1;
            obj.p_SigSrcDCBEVT1    = uint16(v(i)); i=i+1;
            obj.p_CBCLatchDCBEVT1  = uint16(v(i)); i=i+1;
            obj.p_CBCClearDCBEVT1  = uint16(v(i)); i=i+1;
            obj.p_SynchDCBEVT2     = uint16(v(i)); i=i+1;
            obj.p_SigSrcDCBEVT2    = uint16(v(i)); i=i+1;
            obj.p_CBCLatchDCBEVT2  = uint16(v(i)); i=i+1;
            obj.p_CBCClearDCBEVT2  = uint16(v(i)); i=i+1;
            obj.p_DCFilter_Src     = uint16(v(i)); i=i+1;
            obj.p_En_BW            = logical(v(i)); i=i+1;
            obj.p_BW_StartEv       = uint16(v(i)); i=i+1;
            obj.p_BW_Mix_Zero      = logical(v(i)); i=i+1;
            obj.p_BW_Mix_Prd       = logical(v(i)); i=i+1;
            obj.p_BW_Mix_CMPAInc   = logical(v(i)); i=i+1;
            obj.p_BW_Mix_CMPADec   = logical(v(i)); i=i+1;
            obj.p_BW_Mix_CMPBInc   = logical(v(i)); i=i+1;
            obj.p_BW_Mix_CMPBDec   = logical(v(i)); i=i+1;
            obj.p_BW_Mix_CMPCInc   = logical(v(i)); i=i+1;
            obj.p_BW_Mix_CMPCDec   = logical(v(i)); i=i+1;
            obj.p_BW_Mix_CMPDInc   = logical(v(i)); i=i+1;
            obj.p_BW_Mix_CMPDDec   = logical(v(i)); i=i+1;
            obj.p_BW_Offset        = uint16(v(i)); i=i+1;
            obj.p_BW_Length        = uint16(v(i)); i=i+1;
            obj.p_Invert_BW        = logical(v(i)); i=i+1;
            obj.p_En_DC_Capt       = logical(v(i)); i=i+1;
            obj.p_En_DC_Capt_Shad  = logical(v(i)); i=i+1;
            obj.p_DC_Capt_Ev       = uint16(v(i)); i=i+1;
            obj.p_En_EdgeFilter    = logical(v(i)); i=i+1;
            obj.p_EdgeFilterMode   = uint16(v(i)); i=i+1;
            obj.p_EdgeFilterCount  = uint16(v(i)); i=i+1;
            obj.p_En_EF_ValCapt    = logical(v(i)); i=i+1;
            obj.p_EF_CaptSig       = uint16(v(i)); i=i+1;
            obj.p_Start_ValCapt    = logical(v(i)); i=i+1;
            obj.p_StartValCapt     = uint16(v(i)); i=i+1;
            obj.p_StopValCapt      = uint16(v(i)); i=i+1;
            obj.p_Sel_Delayed_EF   = logical(v(i)); i=i+1;
            obj.p_SW_ValDelay      = uint16(v(i)); i=i+1;
            obj.p_ValDelayDiv      = uint16(v(i)); i=i+1;
            obj.p_En_EvDet         = logical(v(i)); i=i+1;
            obj.p_Capt_Input       = uint16(v(i)); i=i+1;
            obj.p_Invert_Capt      = uint8(v(i));  i=i+1;
            obj.p_Capt_Gate        = uint16(v(i)); i=i+1;
            obj.p_Capt_GatePol     = uint8(v(i));  i=i+1;
            % 4 x 15 CombTrip booleans packed as uint32 bitmasks
            obj.p_DCAHigh_CombTrip = uint32(v(i)); i=i+1;
            obj.p_DCALow_CombTrip  = uint32(v(i)); i=i+1;
            obj.p_DCBHigh_CombTrip = uint32(v(i)); i=i+1;
            obj.p_DCBLow_CombTrip  = uint32(v(i)); i=i+1;
            obj.p_Capt_In_CombTrip = uint32(v(i)); i=i+1;
            obj.p_Capt_Gate_CombTrip=uint32(v(i)); i=i+1;

            % --- Dead Band ---
            obj.p_RED_Input        = uint16(v(i)); i=i+1;
            obj.p_FED_Input        = uint16(v(i)); i=i+1;
            obj.p_RED_Polarity     = uint16(v(i)); i=i+1;
            obj.p_FED_Polarity     = uint16(v(i)); i=i+1;
            obj.p_En_RED           = logical(v(i)); i=i+1;
            obj.p_RED_Value        = uint16(v(i)); i=i+1;
            obj.p_En_FED           = logical(v(i)); i=i+1;
            obj.p_FED_Value        = uint16(v(i)); i=i+1;
            obj.p_Swap_XA          = logical(v(i)); i=i+1;
            obj.p_Swap_XB          = logical(v(i)); i=i+1;
            obj.p_En_DB_GL         = logical(v(i)); i=i+1;
            obj.p_En_DB_Shad       = logical(v(i)); i=i+1;
            obj.p_DB_ShadMode      = uint16(v(i)); i=i+1;
            obj.p_En_RED_GL        = logical(v(i)); i=i+1;
            obj.p_En_RED_Shad      = logical(v(i)); i=i+1;
            obj.p_RED_ShadEv       = uint16(v(i)); i=i+1;
            obj.p_En_FED_GL        = logical(v(i)); i=i+1;
            obj.p_En_FED_Shad      = logical(v(i)); i=i+1;
            obj.p_FED_ShadEv       = uint16(v(i)); i=i+1;
            obj.p_DB_ClkRate       = uint16(v(i)); i=i+1;

            % --- Chopper ---
            obj.p_Use_Chopper      = logical(v(i)); i=i+1;
            obj.p_Chop_Duty        = uint16(v(i)); i=i+1;
            obj.p_Chop_Freq        = uint16(v(i)); i=i+1;
            obj.p_Chop_Pulse       = uint16(v(i)); i=i+1;

            % --- Event Trigger ---
            obj.p_En_Int           = logical(v(i)); i=i+1;
            obj.p_Int_EvSrc        = uint16(v(i)); i=i+1;
            obj.p_Int_Mix_Zero     = logical(v(i)); i=i+1;
            obj.p_Int_Mix_Prd      = logical(v(i)); i=i+1;
            obj.p_Int_Mix_CMPAInc  = logical(v(i)); i=i+1;
            obj.p_Int_Mix_CMPADec  = logical(v(i)); i=i+1;
            obj.p_Int_Mix_CMPBInc  = logical(v(i)); i=i+1;
            obj.p_Int_Mix_CMPBDec  = logical(v(i)); i=i+1;
            obj.p_Int_Mix_CMPCInc  = logical(v(i)); i=i+1;
            obj.p_Int_Mix_CMPCDec  = logical(v(i)); i=i+1;
            obj.p_Int_Mix_CMPDInc  = logical(v(i)); i=i+1;
            obj.p_Int_Mix_CMPDDec  = logical(v(i)); i=i+1;
            obj.p_Int_Mix_DCxEVT1  = logical(v(i)); i=i+1;
            obj.p_Int_EvCount      = uint16(v(i)); i=i+1;
            obj.p_En_Int_EvCountInit=logical(v(i)); i=i+1;
            obj.p_Int_EvCountInit  = uint16(v(i)); i=i+1;
            obj.p_En_SOCA          = logical(v(i)); i=i+1;
            obj.p_SOCA_Src         = uint16(v(i)); i=i+1;
            obj.p_SOCA_Mix_Zero    = logical(v(i)); i=i+1;
            obj.p_SOCA_Mix_Prd     = logical(v(i)); i=i+1;
            obj.p_SOCA_Mix_CMPAInc = logical(v(i)); i=i+1;
            obj.p_SOCA_Mix_CMPADec = logical(v(i)); i=i+1;
            obj.p_SOCA_Mix_CMPBInc = logical(v(i)); i=i+1;
            obj.p_SOCA_Mix_CMPBDec = logical(v(i)); i=i+1;
            obj.p_SOCA_Mix_CMPCInc = logical(v(i)); i=i+1;
            obj.p_SOCA_Mix_CMPCDec = logical(v(i)); i=i+1;
            obj.p_SOCA_Mix_CMPDInc = logical(v(i)); i=i+1;
            obj.p_SOCA_Mix_CMPDDec = logical(v(i)); i=i+1;
            obj.p_SOCA_Mix_DCxEVT1 = logical(v(i)); i=i+1;
            obj.p_SOCA_EvCount     = uint16(v(i)); i=i+1;
            obj.p_En_SOCA_EvCountInit=logical(v(i));i=i+1;
            obj.p_SOCA_EvCountInit = uint16(v(i)); i=i+1;
            obj.p_Force_SOCA       = logical(v(i)); i=i+1;
            obj.p_En_SOCB          = logical(v(i)); i=i+1;
            obj.p_SOCB_Src         = uint16(v(i)); i=i+1;
            obj.p_SOCB_Mix_Zero    = logical(v(i)); i=i+1;
            obj.p_SOCB_Mix_Prd     = logical(v(i)); i=i+1;
            obj.p_SOCB_Mix_CMPAInc = logical(v(i)); i=i+1;
            obj.p_SOCB_Mix_CMPADec = logical(v(i)); i=i+1;
            obj.p_SOCB_Mix_CMPBInc = logical(v(i)); i=i+1;
            obj.p_SOCB_Mix_CMPBDec = logical(v(i)); i=i+1;
            obj.p_SOCB_Mix_CMPCInc = logical(v(i)); i=i+1;
            obj.p_SOCB_Mix_CMPCDec = logical(v(i)); i=i+1;
            obj.p_SOCB_Mix_CMPDInc = logical(v(i)); i=i+1;
            obj.p_SOCB_Mix_CMPDDec = logical(v(i)); i=i+1;
            obj.p_SOCB_Mix_DCxEVT1 = logical(v(i)); i=i+1;
            obj.p_SOCB_EvCount     = uint16(v(i)); i=i+1;
            obj.p_En_SOCB_EvCountInit=logical(v(i));i=i+1;
            obj.p_SOCB_EvCountInit = uint16(v(i)); i=i+1;
            obj.p_Force_SOCB       = logical(v(i)); i=i+1;

            % --- HRPWM ---
            obj.p_En_HRPWM         = logical(v(i)); i=i+1;
            obj.p_En_Auto_HRMSTEP  = logical(v(i)); i=i+1;
            obj.p_CtrlModeA        = uint16(v(i)); i=i+1;
            obj.p_CtrlModeB        = uint16(v(i)); i=i+1;
            obj.p_HR_Phase         = uint16(v(i)); i=i+1;
            obj.p_HRPWM_SyncSrc    = uint16(v(i)); i=i+1;
            obj.p_HR_Phase_En      = logical(v(i)); i=i+1;
            obj.p_ChA_EdgeMode     = uint16(v(i)); i=i+1;
            obj.p_HR_CMPA          = uint16(v(i)); i=i+1;
            obj.p_CMPA_HR_LoadEv   = uint16(v(i)); i=i+1;
            obj.p_ChB_EdgeMode     = uint16(v(i)); i=i+1;
            obj.p_HR_CMPB          = uint16(v(i)); i=i+1;
            obj.p_CMPB_HR_LoadEv   = uint16(v(i)); i=i+1;
            obj.p_En_HR_Period     = logical(v(i)); i=i+1;
            obj.p_HR_Period        = uint16(v(i)); i=i+1;
            obj.p_DB_EdgeMode      = uint16(v(i)); i=i+1;
            obj.p_HR_RED           = uint16(v(i)); i=i+1;
            obj.p_RED_HR_LoadEv    = uint16(v(i)); i=i+1;
            obj.p_Swap_AB          = logical(v(i)); i=i+1;
            obj.p_XB_OutSel        = uint16(v(i)); i=i+1;
            obj.p_HR_FED           = uint16(v(i)); i=i+1;
            obj.p_FED_HR_LoadEv    = uint16(v(i)); i=i+1;
            obj.p_En_SFO           = logical(v(i)); i=i+1;
            obj.p_MEP_Scale        = int16(v(i));  i=i+1;

            % --- XCMP ---
            obj.p_En_XCMP          = logical(v(i)); i=i+1;
            obj.p_En_Split_XCMP    = logical(v(i)); i=i+1;
            obj.p_Alloc_XCMP_CMPA       = uint16(v(i)); i=i+1;
            obj.p_Alloc_XCMP_CMPB       = uint16(v(i)); i=i+1;
            obj.p_Specify_Active   = uint16(v(i)); i=i+1;
            obj.p_Specify_Shdw1    = uint16(v(i)); i=i+1;
            obj.p_Specify_Shdw2    = uint16(v(i)); i=i+1;
            obj.p_Specify_Shdw3    = uint16(v(i)); i=i+1;
            % 8 XCMP values each set - stored as 8 consecutive entries
            % packed into single uint32 by MaskInit for efficiency
            % XCMP Active values (8 dialog + 8 initial)
            obj.p_XCMP1_Active = uint32(v(i)); i=i+1;
            obj.p_XCMP2_Active = uint32(v(i)); i=i+1;
            obj.p_XCMP3_Active = uint32(v(i)); i=i+1;
            obj.p_XCMP4_Active = uint32(v(i)); i=i+1;
            obj.p_XCMP5_Active = uint32(v(i)); i=i+1;
            obj.p_XCMP6_Active = uint32(v(i)); i=i+1;
            obj.p_XCMP7_Active = uint32(v(i)); i=i+1;
            obj.p_XCMP8_Active = uint32(v(i)); i=i+1;
            obj.p_XCMP1_Active_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP2_Active_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP3_Active_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP4_Active_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP5_Active_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP6_Active_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP7_Active_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP8_Active_Init = uint32(v(i)); i=i+1;
            % XCMP Shadow1 values
            obj.p_XCMP1_Shdw1 = uint32(v(i)); i=i+1;
            obj.p_XCMP2_Shdw1 = uint32(v(i)); i=i+1;
            obj.p_XCMP3_Shdw1 = uint32(v(i)); i=i+1;
            obj.p_XCMP4_Shdw1 = uint32(v(i)); i=i+1;
            obj.p_XCMP5_Shdw1 = uint32(v(i)); i=i+1;
            obj.p_XCMP6_Shdw1 = uint32(v(i)); i=i+1;
            obj.p_XCMP7_Shdw1 = uint32(v(i)); i=i+1;
            obj.p_XCMP8_Shdw1 = uint32(v(i)); i=i+1;
            obj.p_XCMP1_Shdw1_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP2_Shdw1_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP3_Shdw1_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP4_Shdw1_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP5_Shdw1_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP6_Shdw1_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP7_Shdw1_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP8_Shdw1_Init = uint32(v(i)); i=i+1;
            % XCMP Shadow2 values
            obj.p_XCMP1_Shdw2 = uint32(v(i)); i=i+1;
            obj.p_XCMP2_Shdw2 = uint32(v(i)); i=i+1;
            obj.p_XCMP3_Shdw2 = uint32(v(i)); i=i+1;
            obj.p_XCMP4_Shdw2 = uint32(v(i)); i=i+1;
            obj.p_XCMP5_Shdw2 = uint32(v(i)); i=i+1;
            obj.p_XCMP6_Shdw2 = uint32(v(i)); i=i+1;
            obj.p_XCMP7_Shdw2 = uint32(v(i)); i=i+1;
            obj.p_XCMP8_Shdw2 = uint32(v(i)); i=i+1;
            obj.p_XCMP1_Shdw2_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP2_Shdw2_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP3_Shdw2_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP4_Shdw2_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP5_Shdw2_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP6_Shdw2_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP7_Shdw2_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP8_Shdw2_Init = uint32(v(i)); i=i+1;
            % XCMP Shadow3 values
            obj.p_XCMP1_Shdw3 = uint32(v(i)); i=i+1;
            obj.p_XCMP2_Shdw3 = uint32(v(i)); i=i+1;
            obj.p_XCMP3_Shdw3 = uint32(v(i)); i=i+1;
            obj.p_XCMP4_Shdw3 = uint32(v(i)); i=i+1;
            obj.p_XCMP5_Shdw3 = uint32(v(i)); i=i+1;
            obj.p_XCMP6_Shdw3 = uint32(v(i)); i=i+1;
            obj.p_XCMP7_Shdw3 = uint32(v(i)); i=i+1;
            obj.p_XCMP8_Shdw3 = uint32(v(i)); i=i+1;
            obj.p_XCMP1_Shdw3_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP2_Shdw3_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP3_Shdw3_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP4_Shdw3_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP5_Shdw3_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP6_Shdw3_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP7_Shdw3_Init = uint32(v(i)); i=i+1;
            obj.p_XCMP8_Shdw3_Init = uint32(v(i)); i=i+1;
            obj.p_XMIN_Active      = uint32(v(i)); i=i+1;
            obj.p_XMAX_Active      = uint32(v(i)); i=i+1;
            obj.p_XMIN_Shdw1       = uint32(v(i)); i=i+1;
            obj.p_XMAX_Shdw1       = uint32(v(i)); i=i+1;
            obj.p_XMIN_Shdw2       = uint32(v(i)); i=i+1;
            obj.p_XMAX_Shdw2       = uint32(v(i)); i=i+1;
            obj.p_XMIN_Shdw3       = uint32(v(i)); i=i+1;
            obj.p_XMAX_Shdw3       = uint32(v(i)); i=i+1;
            obj.p_XTBPRD_Active    = uint32(v(i)); i=i+1;
            obj.p_XTBPRD_Shdw1     = uint32(v(i)); i=i+1;
            obj.p_XTBPRD_Shdw2     = uint32(v(i)); i=i+1;
            obj.p_XTBPRD_Shdw3     = uint32(v(i)); i=i+1;
            obj.p_Load_Mode        = uint16(v(i)); i=i+1;
            obj.p_Shadow_Level     = uint16(v(i)); i=i+1;
            obj.p_Shdw_Load_Once   = uint16(v(i)); i=i+1;
            obj.p_Rpt_Cnt_Shdw2    = uint16(v(i)); i=i+1;
            obj.p_Rpt_Cnt_Shdw3    = uint16(v(i)); i=i+1;
            % --- XCMP AQ actions Active ---
            obj.p_AQ_XA_XCMP1_Act  = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP2_Act  = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP3_Act  = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP4_Act  = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP5_Act  = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP6_Act  = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP7_Act  = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP8_Act  = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP5_Act  = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP6_Act  = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP7_Act  = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP8_Act  = uint16(v(i)); i=i+1;
            % --- XCMP AQ actions Shadow1 ---
            obj.p_AQ_XA_XCMP1_S1   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP2_S1   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP3_S1   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP4_S1   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP5_S1   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP6_S1   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP7_S1   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP8_S1   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP5_S1   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP6_S1   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP7_S1   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP8_S1   = uint16(v(i)); i=i+1;
            % --- XCMP AQ actions Shadow2 ---
            obj.p_AQ_XA_XCMP1_S2   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP2_S2   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP3_S2   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP4_S2   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP5_S2   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP6_S2   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP7_S2   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP8_S2   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP5_S2   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP6_S2   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP7_S2   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP8_S2   = uint16(v(i)); i=i+1;
            % --- XCMP AQ actions Shadow3 ---
            obj.p_AQ_XA_XCMP1_S3   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP2_S3   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP3_S3   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP4_S3   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP5_S3   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP6_S3   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP7_S3   = uint16(v(i)); i=i+1;
            obj.p_AQ_XA_XCMP8_S3   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP5_S3   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP6_S3   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP7_S3   = uint16(v(i)); i=i+1;
            obj.p_AQ_XB_XCMP8_S3   = uint16(v(i)); i=i+1;

            % --- Diode Emulation ---
            obj.p_En_DE            = logical(v(i)); i=i+1;
            obj.p_DE_Mode          = uint16(v(i)); i=i+1;
            obj.p_DE_Delay         = uint8(v(i));  i=i+1;
            obj.p_TRIPH            = uint16(v(i)); i=i+1;
            obj.p_TRIPL            = uint16(v(i)); i=i+1;
            obj.p_PWMA_DE_Mode     = uint16(v(i)); i=i+1;
            obj.p_Trip_ChA         = uint16(v(i)); i=i+1;
            obj.p_PWMB_DE_Mode     = uint16(v(i)); i=i+1;
            obj.p_Trip_ChB         = uint16(v(i)); i=i+1;
            obj.p_Bypass_DE        = logical(v(i)); i=i+1;
            obj.p_Force_DEACTIVE   = logical(v(i)); i=i+1;
            obj.p_En_Trip_Mon      = logical(v(i)); i=i+1;
            obj.p_DE_Mon_Thresh    = uint16(v(i)); i=i+1;
            obj.p_Dec_Step         = uint8(v(i));  i=i+1;
            obj.p_Inc_Step         = uint8(v(i));  i=i+1;

            % --- MDL ---
            obj.p_En_MDLA          = logical(v(i)); i=i+1;
            obj.p_Ref_MDLA         = uint32(v(i)); i=i+1;
            obj.p_Inv_Ref_A        = uint32(v(i)); i=i+1;
            obj.p_Delay_PWMA       = uint32(v(i)); i=i+1;
            obj.p_Block_PWMA       = uint32(v(i)); i=i+1;
            obj.p_Block_AND_OR_PWMA= uint32(v(i)); i=i+1;
            obj.p_En_MDLB          = logical(v(i)); i=i+1;
            obj.p_Ref_MDLB         = uint32(v(i)); i=i+1;
            obj.p_Inv_Ref_B        = uint32(v(i)); i=i+1;
            obj.p_Delay_PWMB       = uint32(v(i)); i=i+1;
            obj.p_Block_PWMB       = uint32(v(i)); i=i+1;
            obj.p_Block_AND_OR_PWMB= uint32(v(i)); i=i+1;

            % --- ICL ---
            obj.p_En_ICLA          = logical(v(i)); i=i+1;
            obj.p_IN3_A            = uint32(v(i)); i=i+1;
            obj.p_BlockA_LUT       = uint32(v(i)); i=i+1; % 8 bits packed
            obj.p_En_ICLB          = logical(v(i)); i=i+1;
            obj.p_IN3_B            = uint32(v(i)); i=i+1;
            obj.p_BlockB_LUT       = uint32(v(i)); i=i+1; % 8 bits packed

            % --- Global Load ---
            obj.p_En_GL            = logical(v(i)); i=i+1;
            obj.p_GL_PulseSel      = uint16(v(i)); i=i+1;
            obj.p_GL_StrobePer     = uint16(v(i)); i=i+1;
            obj.p_En_OneShot       = logical(v(i)); i=i+1;
            obj.p_En_Reload_OS     = logical(v(i)); i=i+1;
            obj.p_Force_Load       = logical(v(i)); i=i+1;
            obj.p_GL_PWM_Link      = uint16(v(i)); %i=i+1; % last
        end
    end

    methods (Access = protected)
        function setupImpl(obj, varargin)
            % setupImpl  One-time peripheral initialization at model start.
            %
            % Simulation (coder.target empty):
            %   Calls unpackParams() to populate p_xxx cache from EncodedParams.
            %   No hardware interaction.
            %
            % Code generation (coder.target not empty):
            %   1. Includes MW_EPWM.h for struct type definitions
            %   2. Resolves baseaddr from p_ePWMModule (EPWM0-31 base addresses)
            %   3. Calls each C driver setup function via coder.ceval() passing
            %      a typed struct (coder.cstructname) containing the encoded
            %      parameter values for that module section
            %   Module setup order: TimeBase -> CounterCompare -> ActionQualifier
            %      -> TripZone -> DigitalCompare -> DeadBand -> Chopper
            %      -> EventTrigger -> HRPWM -> XCMP -> DiodeEmulation
            %      -> MDL -> ICL -> GlobalLoad
            % unpackParams runs in both simulation and codegen.
            % In codegen, str2double/strsplit are extrinsic so all p_xxx
            % values become compile-time constants - no runtime decode loop.
            coder.extrinsic('strsplit', 'str2double');
            obj.unpackParams();

            if isempty(coder.target)
                % Simulation: p_xxx now populated, nothing further needed.
                return;
            else
                coder.cinclude('MW_EPWM.h');
                % Resolve base address from ePWM module number at code-generation
                % time. EncodedParams is a Nontunable char property so it is
                % visible as a compile-time constant to the codegen engine.
                % Parse the first token (p_ePWMModule) directly from it using
                % extrinsic + coder.const so the result is a codegen constant.
                % Build the C macro name as a MATLAB string and pass to
                % coder.opaque - emits a single literal, no switch generated.
                % Pattern mirrors PWM.m: coder.opaque(type, constString).
                tokens = coder.const(strsplit(obj.EncodedParams, ','));
                moduleIdx = coder.const(num2str(str2double(tokens{1})));
                baseName  = coder.const(['CSL_CONTROLSS_G0_EPWM' moduleIdx '_U_BASE']);
                obj.baseaddr = coder.opaque('uint32_T', baseName);
                obj.module_instance = coder.opaque('uint32_T', moduleIdx);


                % Time Base struct
                tb = struct(...
                    'base',                  obj.baseaddr, ...
                    'instance',              obj.module_instance, ...
                    'emulation_mode',        obj.p_EmulationMode, ...
                    'tbclk',                 obj.p_TBCLK, ...
                    'hsclkdiv',              obj.p_HSPCLKDIV, ...
                    'timebaseperiod',        uint16(obj.p_Timer_Period), ...
                    'enable_timebase_global_load_mode', obj.p_Enable_TB_GL_Mode, ...
                    'globalLoadRegister',    obj.p_GlobalRegisterLoad, ...
                    'period_load',           obj.p_PeriodLoadMode, ...
                    'periodShadowLoadMode',  obj.p_PeriodLoadEvent, ...
                    'timeBaseCountValue',    obj.p_CounterInitialValue, ...
                    'counterMode',           obj.p_CounterMode, ...
                    'phaseShiftLoadEnable',  obj.p_Phase_Shift_Load_En, ...
                    'phaseCount',            obj.p_Phase_Shift_Value, ...
                    'SoftwareForceSyncOut',  obj.p_SW_Force_SyncOut, ...
                    'CounterZeroSyncOut',    obj.p_Ctr_Zero_SyncOut, ...
                    'CounterCompareBSyncOut',obj.p_Ctr_CMPB_SyncOut, ...
                    'CounterCompareCSyncOut',obj.p_Ctr_CMPC_SyncOut, ...
                    'CounterCompareDSyncOut',obj.p_Ctr_CMPD_SyncOut, ...
                    'DCAEVT1SyncOut',        obj.p_DCA_Evt1_Sync, ...
                    'DCAEVT2SyncOut',        obj.p_DCB_Evt1_Sync, ...
                    'syncInPulseSource',     obj.p_SyncInPulseSrc, ...
                    'oneShotTrigger',        obj.p_OneShotTrigger);
                coder.cstructname(tb,'TimeBaseStruct','extern','HeaderFile','MW_EPWM.h');
                coder.ceval('epwm_timebase_setup', coder.ref(tb));

                % Initial period / CMP values
                % Direct string comparison on Nontunable properties
                if strcmp(obj.SpecifyTimerPeriod, 'Input Port')
                    coder.ceval('EPWM_setTimeBasePeriod', obj.baseaddr, obj.p_Timer_Initial_Period);
                else
                    coder.ceval('EPWM_setTimeBasePeriod', obj.baseaddr, obj.p_Timer_Period);
                end
                if strcmp(obj.SpecifyCMPAVia, 'Input Port')
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPAModule, obj.p_CMPA_Initial);
                else
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPAModule, obj.p_CMPAValue);
                end
                if strcmp(obj.SpecifyCMPBVia, 'Input Port')
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPBModule, obj.p_CMPB_Initial);
                else
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPBModule, obj.p_CMPBValue);
                end
                if strcmp(obj.SpecifyCMPCVia, 'Input Port')
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPCModule, obj.p_CMPC_Initial);
                else
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPCModule, obj.p_CMPCValue);
                end
                if strcmp(obj.SpecifyCMPDVia, 'Input Port')
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPDModule, obj.p_CMPD_Initial);
                else
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPDModule, obj.p_CMPDValue);
                end

                % Counter Compare struct
                cc = struct(...
                    'base',                  obj.baseaddr, ...
                    'counter_cmpa_module',   obj.p_CounterCMPAModule, ...
                    'EnableGlobalLoadCMPA',  obj.p_En_GL_CMPA, ...
                    'GlobalLoadRegisterCMPA',obj.p_GL_Reg_CMPA, ...
                    'EnableShadowLoadCMPA',  obj.p_En_Shadow_CMPA, ...
                    'ShadowAMode',           obj.p_SHDWAMODE, ...
                    'Enable_LinkCMPA',       obj.p_En_Link_CMPA, ...
                    'CMPACurrentLink',       obj.p_ePWMLinkCMPA, ...
                    'counter_cmpa_value',    uint16(obj.p_CMPAValue), ...
                    'counter_cmpb_module',   obj.p_CounterCMPBModule, ...
                    'EnableGlobalLoadCMPB',  obj.p_En_GL_CMPB, ...
                    'GlobalLoadRegisterCMPB',obj.p_GL_Reg_CMPB, ...
                    'EnableShadowLoadCMPB',  obj.p_En_Shadow_CMPB, ...
                    'ShadowBMode',           obj.p_SHDWBMODE, ...
                    'Enable_LinkCMPB',       obj.p_En_Link_CMPB, ...
                    'CMPBCurrentLink',       obj.p_ePWMLinkCMPB, ...
                    'counter_cmpb_value',    uint16(obj.p_CMPBValue), ...
                    'counter_cmpc_module',   obj.p_CounterCMPCModule, ...
                    'EnableGlobalLoadCMPC',  obj.p_En_GL_CMPC, ...
                    'GlobalLoadRegisterCMPC',obj.p_GL_Reg_CMPC, ...
                    'EnableShadowLoadCMPC',  obj.p_En_Shadow_CMPC, ...
                    'ShadowCMode',           obj.p_SHDWCMODE, ...
                    'Enable_LinkCMPC',       obj.p_En_Link_CMPC, ...
                    'CMPCCurrentLink',       obj.p_ePWMLinkCMPC, ...
                    'counter_cmpc_value',    uint16(obj.p_CMPCValue), ...
                    'counter_cmpd_module',   obj.p_CounterCMPDModule, ...
                    'EnableGlobalLoadCMPD',  obj.p_En_GL_CMPD, ...
                    'GlobalLoadRegisterCMPD',obj.p_GL_Reg_CMPD, ...
                    'EnableShadowLoadCMPD',  obj.p_En_Shadow_CMPD, ...
                    'ShadowDMode',           obj.p_SHDWDMODE, ...
                    'Enable_LinkCMPD',       obj.p_En_Link_CMPD, ...
                    'CMPDCurrentLink',       obj.p_ePWMLinkCMPD, ...
                    'counter_cmpd_value',    uint16(obj.p_CMPDValue));
                coder.cstructname(cc,'CounterCompareStruct','extern','HeaderFile','MW_EPWM.h');
                coder.ceval('epwm_counter_compare_setup', coder.ref(cc));

                % Action Qualifier struct
                aq = struct(...
                    'base',                          obj.baseaddr, ...
                    'Enable_softwareForceGlobalLoad', obj.p_En_SW_Force_GL, ...
                    'GlobalLoadRegisterContSWForce',  obj.p_ContSWForce_GL_Reg, ...
                    'cont_force_shadow_mode',         obj.p_SW_Force_Shadow, ...
                    'AQ_T1_TriggerSource',            obj.p_T1TriggerSource, ...
                    'AQ_T2_TriggerSource',            obj.p_T2TriggerSource, ...
                    'Enable_ePWMXAGlobalLoad',        obj.p_En_XA_GL, ...
                    'ePWMXAGlobalLoadRegister',       obj.p_XA_GL_Reg, ...
                    'Enable_ePWMXAShadowMode',        obj.p_En_XA_Shadow, ...
                    'AQ_ModuleA',                     obj.p_AQ_ModuleA, ...
                    'ePWMXAShadowLoadEvent',          obj.p_XA_ShadowLoadEv, ...
                    'ePWMXA_OneTimeSWForceAction',    obj.p_XA_OneTimeSWForce, ...
                    'ePWMXA_ContSWForceAction',       obj.p_XA_ContSWForce, ...
                    'ePWMXA_TbctrZero',               obj.p_XA_TbctrZero, ...
                    'ePWMXA_TbctrPrd',                obj.p_XA_TbctrPrd, ...
                    'ePWMXA_TbctrCMPAUp',             obj.p_XA_TbctrCMPAUp, ...
                    'ePWMXA_TbctrCMPADown',           obj.p_XA_TbctrCMPADown, ...
                    'ePWMXA_TbctrCMPBUp',             obj.p_XA_TbctrCMPBUp, ...
                    'ePWMXA_TbctrCMPBDown',           obj.p_XA_TbctrCMPBDown, ...
                    'ePWMXA_TbctrT1Up',               obj.p_XA_T1Up, ...
                    'ePWMXA_TbctrT1Down',             obj.p_XA_T1Down, ...
                    'ePWMXA_TbctrT2Up',               obj.p_XA_T2Up, ...
                    'ePWMXA_TbctrT2Down',             obj.p_XA_T2Down, ...
                    'Enable_ePWMXBGlobalLoad',        obj.p_En_XB_GL, ...
                    'ePWMXBGlobalLoadRegister',       obj.p_XB_GL_Reg, ...
                    'Enable_ePWMXBShadowMode',        obj.p_En_XB_Shadow, ...
                    'AQ_ModuleB',                     obj.p_AQ_ModuleB, ...
                    'ePWMXBShadowLoadEvent',          obj.p_XB_ShadowLoadEv, ...
                    'ePWMXB_OneTimeSWForceAction',    obj.p_XB_OneTimeSWForce, ...
                    'ePWMXB_ContSWForceAction',       obj.p_XB_ContSWForce, ...
                    'ePWMXB_TbctrZero',               obj.p_XB_TbctrZero, ...
                    'ePWMXB_TbctrPrd',                obj.p_XB_TbctrPrd, ...
                    'ePWMXB_TbctrCMPAUp',             obj.p_XB_TbctrCMPAUp, ...
                    'ePWMXB_TbctrCMPADown',           obj.p_XB_TbctrCMPADown, ...
                    'ePWMXB_TbctrCMPBUp',             obj.p_XB_TbctrCMPBUp, ...
                    'ePWMXB_TbctrCMPBDown',           obj.p_XB_TbctrCMPBDown, ...
                    'ePWMXB_TbctrT1Up',               obj.p_XB_T1Up, ...
                    'ePWMXB_TbctrT1Down',             obj.p_XB_T1Down, ...
                    'ePWMXB_TbctrT2Up',               obj.p_XB_T2Up, ...
                    'ePWMXB_TbctrT2Down',             obj.p_XB_T2Down);
                coder.cstructname(aq,'ActionQualifierStruct','extern','HeaderFile','MW_EPWM.h');
                coder.ceval('epwm_action_qualifier_setup', coder.ref(aq));

                % Trip Zone struct
                tz = struct(...
                    'base',                          obj.baseaddr, ...
                    'advanced_epwm_tripzone_actions', obj.p_Adv_TZ, ...
                    'TZB_D',                         obj.p_TZBD, ...
                    'TZB_U',                         obj.p_TZBU, ...
                    'TZA_D',                         obj.p_TZAD, ...
                    'TZA_U',                         obj.p_TZAU, ...
                    'DCAEVT1_U',                     obj.p_DCAEVT1U, ...
                    'DCAEVT1_D',                     obj.p_DCAEVT1D, ...
                    'DCAEVT2_U',                     obj.p_DCAEVT2U, ...
                    'DCAEVT2_D',                     obj.p_DCAEVT2D, ...
                    'DCBEVT1_U',                     obj.p_DCBEVT1U, ...
                    'DCBEVT1_D',                     obj.p_DCBEVT1D, ...
                    'DCBEVT2_U',                     obj.p_DCBEVT2U, ...
                    'DCBEVT2_D',                     obj.p_DCBEVT2D, ...
                    'TZA_Event',                     obj.p_TZAEvent, ...
                    'TZB_Event',                     obj.p_TZBEvent, ...
                    'DCAEVT1_Event',                 obj.p_DCAEVT1Event, ...
                    'DCAEVT2_Event',                 obj.p_DCAEVT2Event, ...
                    'DCBEVT1_Event',                 obj.p_DCBEVT1Event, ...
                    'DCBEVT2_Event',                 obj.p_DCBEVT2Event, ...
                    'enable_EPWM_TZ_SIGNAL_OSHT1',   obj.p_OS_TZ1, ...
                    'enable_EPWM_TZ_SIGNAL_OSHT2',   obj.p_OS_TZ2, ...
                    'enable_EPWM_TZ_SIGNAL_OSHT3',   obj.p_OS_TZ3, ...
                    'enable_EPWM_TZ_SIGNAL_OSHT4',   obj.p_OS_TZ4, ...
                    'enable_EPWM_TZ_SIGNAL_OSHT5',   obj.p_OS_TZ5, ...
                    'enable_EPWM_TZ_SIGNAL_OSHT6',   obj.p_OS_TZ6, ...
                    'enable_EPWM_TZ_SIGNAL_DCAEVT1', obj.p_OS_DCAEVT1, ...
                    'enable_EPWM_TZ_SIGNAL_DCBEVT1', obj.p_OS_DCBEVT1, ...
                    'enable_EPWM_TZ_SIGNAL_CBC1',    obj.p_CBC_TZ1, ...
                    'enable_EPWM_TZ_SIGNAL_CBC2',    obj.p_CBC_TZ2, ...
                    'enable_EPWM_TZ_SIGNAL_CBC3',    obj.p_CBC_TZ3, ...
                    'enable_EPWM_TZ_SIGNAL_CBC4',    obj.p_CBC_TZ4, ...
                    'enable_EPWM_TZ_SIGNAL_CBC5',    obj.p_CBC_TZ5, ...
                    'enable_EPWM_TZ_SIGNAL_CBC6',    obj.p_CBC_TZ6, ...
                    'enable_EPWM_TZ_SIGNAL_DCAEVT2', obj.p_CBC_DCAEVT2, ...
                    'enable_EPWM_TZ_SIGNAL_DCBEVT2', obj.p_CBC_DCBEVT2, ...
                    'CBC_Clear_Event',               obj.p_CBCLatchClear, ...
                    'CBC_interrupt',                 obj.p_TZ_CBC_Int, ...
                    'OneShot_interrupt',             obj.p_TZ_OS_Int, ...
                    'DCAEVT1_interrupt',             obj.p_DCAEVT1_Int, ...
                    'DCAEVT2_interrupt',             obj.p_DCAEVT2_Int, ...
                    'DCBEVT1_interrupt',             obj.p_DCBEVT1_Int, ...
                    'DCBEVT2_interrupt',             obj.p_DCBEVT2_Int);
                coder.cstructname(tz,'TripZoneStruct','extern','HeaderFile','MW_EPWM.h');
                coder.ceval('epwm_trip_zone_setup', coder.ref(tz));

                % Digital Compare struct
                % Helper: unpack a uint32 bitmask into 15 individual booleans
                % bit0=Trip1 ... bit14=Trip15
                dc_dca_high = bitand(bitshift(obj.p_DCAHigh_CombTrip, -(0:14)), uint32(1));
                dc_dca_low  = bitand(bitshift(obj.p_DCALow_CombTrip,  -(0:14)), uint32(1));
                dc_dcb_high = bitand(bitshift(obj.p_DCBHigh_CombTrip, -(0:14)), uint32(1));
                dc_dcb_low  = bitand(bitshift(obj.p_DCBLow_CombTrip,  -(0:14)), uint32(1));
                dc_cap_in   = bitand(bitshift(obj.p_Capt_In_CombTrip,  -(0:14)), uint32(1));
                dc_cap_gate = bitand(bitshift(obj.p_Capt_Gate_CombTrip,-(0:14)), uint32(1));
                dc = struct(...
                    'base',                              obj.baseaddr, ...
                    'DCFilter_InputEventSource',         obj.p_DCFilter_Src, ...
                    'EnableBlankingWindow',              obj.p_En_BW, ...
                    'BWStartEvent',                      obj.p_BW_StartEv, ...
                    'Enable_MixedEvent_TBCTRZero',       obj.p_BW_Mix_Zero, ...
                    'Enable_MixedEvent_TBCTRPeriod',     obj.p_BW_Mix_Prd, ...
                    'Enable_MixedEvent_TBCTRCMPAIncreasing', obj.p_BW_Mix_CMPAInc, ...
                    'Enable_MixedEvent_TBCTRCMPADecreasing', obj.p_BW_Mix_CMPADec, ...
                    'Enable_MixedEvent_TBCTRCMPBIncreasing', obj.p_BW_Mix_CMPBInc, ...
                    'Enable_MixedEvent_TBCTRCMPBDecreasing', obj.p_BW_Mix_CMPBDec, ...
                    'Enable_MixedEvent_TBCTRCMPCIncreasing', obj.p_BW_Mix_CMPCInc, ...
                    'Enable_MixedEvent_TBCTRCMPCDecreasing', obj.p_BW_Mix_CMPCDec, ...
                    'Enable_MixedEvent_TBCTRCMPDIncreasing', obj.p_BW_Mix_CMPDInc, ...
                    'Enable_MixedEvent_TBCTRCMPDDecreasing', obj.p_BW_Mix_CMPDDec, ...
                    'BW_Offset',                         obj.p_BW_Offset, ...
                    'BW_Length',                         obj.p_BW_Length, ...
                    'Enable_InvertBW',                   obj.p_Invert_BW, ...
                    'Enable_DCCounterCapture',           obj.p_En_DC_Capt, ...
                    'Enable_ShadowMode',                 obj.p_En_DC_Capt_Shad, ...
                    'Enable_EdgeFilter',                 obj.p_En_EdgeFilter, ...
                    'edgeMode',                          obj.p_EdgeFilterMode, ...
                    'edgeCount',                         obj.p_EdgeFilterCount, ...
                    'Enable_EdgeFilterValleyCapture',    obj.p_En_EF_ValCapt, ...
                    'trigger',                           obj.p_EF_CaptSig, ...
                    'startCount',                        obj.p_StartValCapt, ...
                    'stopCount',                         obj.p_StopValCapt, ...
                    'selectDelayedOutputEdgeFilter',     obj.p_Sel_Delayed_EF, ...
                    'DelayOffset',                       obj.p_SW_ValDelay, ...
                    'delayMode',                         obj.p_ValDelayDiv, ...
                    'TripInputDCAH',                     obj.p_DCAHigh, ...
                    'TripInputDCAL',                     obj.p_DCALow, ...
                    'Compare1A_Condition',               obj.p_DC1A_Cond, ...
                    'Compare2A_Condition',               obj.p_DC2A_Cond, ...
                    'Enable_ADCSOCDCAEVT1',              obj.p_ADC_SOC_DCAEVT1, ...
                    'Enable_SYNCOUTDCAEVT1',             obj.p_SYNC_DCAEVT1, ...
                    'SynchModeDCAEVT1',                  obj.p_SynchDCAEVT1, ...
                    'SignalSourceDCAEVT1',               obj.p_SigSrcDCAEVT1, ...
                    'CBCLatchModeDCAEVT1',               obj.p_CBCLatchDCAEVT1, ...
                    'CBCLatchClearDCAEVT1',              obj.p_CBCClearDCAEVT1, ...
                    'SynchModeDCAEVT2',                  obj.p_SynchDCAEVT2, ...
                    'SignalSourceDCAEVT2',               obj.p_SigSrcDCAEVT2, ...
                    'CBCLatchModeDCAEVT2',               obj.p_CBCLatchDCAEVT2, ...
                    'CBCLatchClearDCAEVT2',              obj.p_CBCClearDCAEVT2, ...
                    'TripInputDCBH',                     obj.p_DCBHigh, ...
                    'TripInputDCBL',                     obj.p_DCBLow, ...
                    'Compare1B_Condition',               obj.p_DC1B_Cond, ...
                    'Compare2B_Condition',               obj.p_DC2B_Cond, ...
                    'Enable_ADCSOCDCBEVT1',              obj.p_ADC_SOC_DCBEVT1, ...
                    'Enable_SYNCOUTDCBEVT1',             obj.p_SYNC_DCBEVT1, ...
                    'SynchModeDCBEVT1',                  obj.p_SynchDCBEVT1, ...
                    'SignalSourceDCBEVT1',               obj.p_SigSrcDCBEVT1, ...
                    'CBCLatchModeDCBEVT1',               obj.p_CBCLatchDCBEVT1, ...
                    'CBCLatchClearDCBEVT1',              obj.p_CBCClearDCBEVT1, ...
                    'SynchModeDCBEVT2',                  obj.p_SynchDCBEVT2, ...
                    'SignalSourceDCBEVT2',               obj.p_SigSrcDCBEVT2, ...
                    'CBCLatchModeDCBEVT2',               obj.p_CBCLatchDCBEVT2, ...
                    'CBCLatchClearDCBEVT2',              obj.p_CBCClearDCBEVT2, ...
                    'Enable_Edge_Detection',             obj.p_En_EvDet, ...
                    'Capture_Input',                     obj.p_Capt_Input, ...
                    'Invert_Capture_Input_Polarity',     obj.p_Invert_Capt, ...
                    'Capture_Gate',                      obj.p_Capt_Gate, ...
                    'Capture_Gate_Polarity_Sel',         obj.p_Capt_GatePol, ...
                    'Capture_Input_Trip1',  logical(dc_cap_in(1)),  'Capture_Input_Trip2',  logical(dc_cap_in(2)),  'Capture_Input_Trip3',  logical(dc_cap_in(3)), ...
                    'Capture_Input_Trip4',  logical(dc_cap_in(4)),  'Capture_Input_Trip5',  logical(dc_cap_in(5)),  'Capture_Input_Trip6',  logical(dc_cap_in(6)), ...
                    'Capture_Input_Trip7',  logical(dc_cap_in(7)),  'Capture_Input_Trip8',  logical(dc_cap_in(8)),  'Capture_Input_Trip9',  logical(dc_cap_in(9)), ...
                    'Capture_Input_Trip10', logical(dc_cap_in(10)), 'Capture_Input_Trip11', logical(dc_cap_in(11)), 'Capture_Input_Trip12', logical(dc_cap_in(12)), ...
                    'Capture_Input_Trip13', logical(dc_cap_in(13)), 'Capture_Input_Trip14', logical(dc_cap_in(14)), 'Capture_Input_Trip15', logical(dc_cap_in(15)), ...
                    'Capture_Gate_Trip1',   logical(dc_cap_gate(1)),  'Capture_Gate_Trip2',   logical(dc_cap_gate(2)),  'Capture_Gate_Trip3',   logical(dc_cap_gate(3)), ...
                    'Capture_Gate_Trip4',   logical(dc_cap_gate(4)),  'Capture_Gate_Trip5',   logical(dc_cap_gate(5)),  'Capture_Gate_Trip6',   logical(dc_cap_gate(6)), ...
                    'Capture_Gate_Trip7',   logical(dc_cap_gate(7)),  'Capture_Gate_Trip8',   logical(dc_cap_gate(8)),  'Capture_Gate_Trip9',   logical(dc_cap_gate(9)), ...
                    'Capture_Gate_Trip10',  logical(dc_cap_gate(10)), 'Capture_Gate_Trip11',  logical(dc_cap_gate(11)), 'Capture_Gate_Trip12',  logical(dc_cap_gate(12)), ...
                    'Capture_Gate_Trip13',  logical(dc_cap_gate(13)), 'Capture_Gate_Trip14',  logical(dc_cap_gate(14)), 'Capture_Gate_Trip15',  logical(dc_cap_gate(15)), ...
                    'DCAHighCombTrip1',  logical(dc_dca_high(1)),  'DCAHighCombTrip2',  logical(dc_dca_high(2)),  'DCAHighCombTrip3',  logical(dc_dca_high(3)), ...
                    'DCAHighCombTrip4',  logical(dc_dca_high(4)),  'DCAHighCombTrip5',  logical(dc_dca_high(5)),  'DCAHighCombTrip6',  logical(dc_dca_high(6)), ...
                    'DCAHighCombTrip7',  logical(dc_dca_high(7)),  'DCAHighCombTrip8',  logical(dc_dca_high(8)),  'DCAHighCombTrip9',  logical(dc_dca_high(9)), ...
                    'DCAHighCombTrip10', logical(dc_dca_high(10)), 'DCAHighCombTrip11', logical(dc_dca_high(11)), 'DCAHighCombTrip12', logical(dc_dca_high(12)), ...
                    'DCAHighCombTrip13', logical(dc_dca_high(13)), 'DCAHighCombTrip14', logical(dc_dca_high(14)), 'DCAHighCombTrip15', logical(dc_dca_high(15)), ...
                    'DCALowCombTrip1',   logical(dc_dca_low(1)),   'DCALowCombTrip2',   logical(dc_dca_low(2)),   'DCALowCombTrip3',   logical(dc_dca_low(3)), ...
                    'DCALowCombTrip4',   logical(dc_dca_low(4)),   'DCALowCombTrip5',   logical(dc_dca_low(5)),   'DCALowCombTrip6',   logical(dc_dca_low(6)), ...
                    'DCALowCombTrip7',   logical(dc_dca_low(7)),   'DCALowCombTrip8',   logical(dc_dca_low(8)),   'DCALowCombTrip9',   logical(dc_dca_low(9)), ...
                    'DCALowCombTrip10',  logical(dc_dca_low(10)),  'DCALowCombTrip11',  logical(dc_dca_low(11)),  'DCALowCombTrip12',  logical(dc_dca_low(12)), ...
                    'DCALowCombTrip13',  logical(dc_dca_low(13)),  'DCALowCombTrip14',  logical(dc_dca_low(14)),  'DCALowCombTrip15',  logical(dc_dca_low(15)), ...
                    'DCBHighCombTrip1',  logical(dc_dcb_high(1)),  'DCBHighCombTrip2',  logical(dc_dcb_high(2)),  'DCBHighCombTrip3',  logical(dc_dcb_high(3)), ...
                    'DCBHighCombTrip4',  logical(dc_dcb_high(4)),  'DCBHighCombTrip5',  logical(dc_dcb_high(5)),  'DCBHighCombTrip6',  logical(dc_dcb_high(6)), ...
                    'DCBHighCombTrip7',  logical(dc_dcb_high(7)),  'DCBHighCombTrip8',  logical(dc_dcb_high(8)),  'DCBHighCombTrip9',  logical(dc_dcb_high(9)), ...
                    'DCBHighCombTrip10', logical(dc_dcb_high(10)), 'DCBHighCombTrip11', logical(dc_dcb_high(11)), 'DCBHighCombTrip12', logical(dc_dcb_high(12)), ...
                    'DCBHighCombTrip13', logical(dc_dcb_high(13)), 'DCBHighCombTrip14', logical(dc_dcb_high(14)), 'DCBHighCombTrip15', logical(dc_dcb_high(15)), ...
                    'DCBLowCombTrip1',   logical(dc_dcb_low(1)),   'DCBLowCombTrip2',   logical(dc_dcb_low(2)),   'DCBLowCombTrip3',   logical(dc_dcb_low(3)), ...
                    'DCBLowCombTrip4',   logical(dc_dcb_low(4)),   'DCBLowCombTrip5',   logical(dc_dcb_low(5)),   'DCBLowCombTrip6',   logical(dc_dcb_low(6)), ...
                    'DCBLowCombTrip7',   logical(dc_dcb_low(7)),   'DCBLowCombTrip8',   logical(dc_dcb_low(8)),   'DCBLowCombTrip9',   logical(dc_dcb_low(9)), ...
                    'DCBLowCombTrip10',  logical(dc_dcb_low(10)),  'DCBLowCombTrip11',  logical(dc_dcb_low(11)),  'DCBLowCombTrip12',  logical(dc_dcb_low(12)), ...
                    'DCBLowCombTrip13',  logical(dc_dcb_low(13)),  'DCBLowCombTrip14',  logical(dc_dcb_low(14)),  'DCBLowCombTrip15',  logical(dc_dcb_low(15)));
                coder.cstructname(dc,'DigitalCompareStruct','extern','HeaderFile','MW_EPWM.h');
                coder.ceval('epwm_digital_compare_setup', coder.ref(dc));

                % Dead Band struct
                db = struct(...
                    'base',                             obj.baseaddr, ...
                    'RisingEdgeDelayInput',             obj.p_RED_Input, ...
                    'FallingEdgeDelayInput',            obj.p_FED_Input, ...
                    'RED_DeadBandPolarity',             obj.p_RED_Polarity, ...
                    'FED_DeadBandPolarity',             obj.p_FED_Polarity, ...
                    'Enable_RisingEdgeDelay',           obj.p_En_RED, ...
                    'Rising_Edge_Delay_Value',          obj.p_RED_Value, ...
                    'Enable_FallingEdgeDelay',          obj.p_En_FED, ...
                    'Falling_Edge_Delay_Value',         obj.p_FED_Value, ...
                    'Swap_Output_ePWMXA',               obj.p_Swap_XA, ...
                    'Swap_Output_ePWMXB',               obj.p_Swap_XB, ...
                    'Enable_DeadbandControlGlobalLoad', obj.p_En_DB_GL, ...
                    'DeadbandGlobalLoadRegister',       obj.p_DB_GL_Reg, ...
                    'Enable_DeadbandControlShadowMode', obj.p_En_DB_Shad, ...
                    'DeadbandLoadMode',                 obj.p_DB_ShadMode, ...
                    'Enable_REDGlobalLoad',             obj.p_En_RED_GL, ...
                    'REDGlobalLoadRegister',            obj.p_RED_GL_Reg, ...
                    'Enable_REDShadowMode',             obj.p_En_RED_Shad, ...
                    'RisingEdgeLoadMode',               obj.p_RED_ShadEv, ...
                    'Enable_FEDGlobalLoad',             obj.p_En_FED_GL, ...
                    'FEDGlobalLoadRegister',            obj.p_FED_GL_Reg, ...
                    'Enable_FEDShadowMode',             obj.p_En_FED_Shad, ...
                    'FallingEdgeLoadMode',              obj.p_FED_ShadEv, ...
                    'DeadBandClockRate',                obj.p_DB_ClkRate);
                coder.cstructname(db,'DeadBandStruct','extern','HeaderFile','MW_EPWM.h');
                coder.ceval('epwm_deadband_setup', coder.ref(db));

                % Chopper struct
                if (obj.p_Use_Chopper)
                    chop = struct(...
                        'base',            obj.baseaddr, ...
                        'UseChopper',      obj.p_Use_Chopper, ...
                        'DutyCycle',       obj.p_Chop_Duty, ...
                        'freqDiv',         obj.p_Chop_Freq, ...
                        'FirstPulseWidth', obj.p_Chop_Pulse);
                    coder.cstructname(chop,'ChopperStruct','extern','HeaderFile','MW_EPWM.h');
                    coder.ceval('epwm_chopper_setup', coder.ref(chop));
                end
                % Only generate code and call setup if Interrupts, SOCA, or SOCB is enabled
                if (obj.p_En_Int || obj.p_En_SOCA || obj.p_En_SOCB)
                    % Event Trigger struct
                    et = struct(...
                        'base',                                  obj.baseaddr, ...
                        'Enable_EPWMInterrupt',                  obj.p_En_Int, ...
                        'Enable_RisingEdgeDelay',                false, ...
                        'InterruptEventSource',                  obj.p_Int_EvSrc, ...
                        'Enable_EventMixedSourceTbctrZero',      obj.p_Int_Mix_Zero, ...
                        'Enable_EventMixedSourceTbctrPeriod',    obj.p_Int_Mix_Prd, ...
                        'Enable_EventMixedSourceTbctrCMPAInc',   obj.p_Int_Mix_CMPAInc, ...
                        'Enable_EventMixedSourceTbctrCMPADec',   obj.p_Int_Mix_CMPADec, ...
                        'Enable_EventMixedSourceTbctrCMPBInc',   obj.p_Int_Mix_CMPBInc, ...
                        'Enable_EventMixedSourceTbctrCMPBDec',   obj.p_Int_Mix_CMPBDec, ...
                        'Enable_EventMixedSourceTbctrCMPCInc',   obj.p_Int_Mix_CMPCInc, ...
                        'Enable_EventMixedSourceTbctrCMPCDec',   obj.p_Int_Mix_CMPCDec, ...
                        'Enable_EventMixedSourceTbctrCMPDInc',   obj.p_Int_Mix_CMPDInc, ...
                        'Enable_EventMixedSourceTbctrCMPDDec',   obj.p_Int_Mix_CMPDDec, ...
                        'Enable_EventMixedSourceDCxEVT1',        obj.p_Int_Mix_DCxEVT1, ...
                        'eventCount',                            obj.p_Int_EvCount, ...
                        'Enable_InterruptEventCountInitialValue', obj.p_En_Int_EvCountInit, ...
                        'EventCountInitValue',                   obj.p_Int_EvCountInit, ...
                        'SOCATriggerEnable',                     obj.p_En_SOCA, ...
                        'SOCASource',                            obj.p_SOCA_Src, ...
                        'Enable_SOCAMixedSourceTbctrZero',       obj.p_SOCA_Mix_Zero, ...
                        'Enable_SOCAMixedSourceTbctrPeriod',     obj.p_SOCA_Mix_Prd, ...
                        'Enable_SOCAMixedSourceTbctrCMPAInc',    obj.p_SOCA_Mix_CMPAInc, ...
                        'Enable_SOCAMixedSourceTbctrCMPADec',    obj.p_SOCA_Mix_CMPADec, ...
                        'Enable_SOCAMixedSourceTbctrCMPBInc',    obj.p_SOCA_Mix_CMPBInc, ...
                        'Enable_SOCAMixedSourceTbctrCMPBDec',    obj.p_SOCA_Mix_CMPBDec, ...
                        'Enable_SOCAMixedSourceTbctrCMPCInc',    obj.p_SOCA_Mix_CMPCInc, ...
                        'Enable_SOCAMixedSourceTbctrCMPCDec',    obj.p_SOCA_Mix_CMPCDec, ...
                        'Enable_SOCAMixedSourceTbctrCMPDInc',    obj.p_SOCA_Mix_CMPDInc, ...
                        'Enable_SOCAMixedSourceTbctrCMPDDec',    obj.p_SOCA_Mix_CMPDDec, ...
                        'Enable_SOCAMixedSourceDCxEVT1',         obj.p_SOCA_Mix_DCxEVT1, ...
                        'SOCA_TriggerEventCount',                obj.p_SOCA_EvCount, ...
                        'Enable_SOCATriggerEventCountInit',      obj.p_En_SOCA_EvCountInit, ...
                        'SOCATriggerInitValue',                  obj.p_SOCA_EvCountInit, ...
                        'SOCA_ForceInterruptEvent',              obj.p_Force_SOCA, ...
                        'SOCBTriggerEnable',                     obj.p_En_SOCB, ...
                        'SOCBSource',                            obj.p_SOCB_Src, ...
                        'Enable_SOCBMixedSourceTbctrZero',       obj.p_SOCB_Mix_Zero, ...
                        'Enable_SOCBMixedSourceTbctrPeriod',     obj.p_SOCB_Mix_Prd, ...
                        'Enable_SOCBMixedSourceTbctrCMPAInc',    obj.p_SOCB_Mix_CMPAInc, ...
                        'Enable_SOCBMixedSourceTbctrCMPADec',    obj.p_SOCB_Mix_CMPADec, ...
                        'Enable_SOCBMixedSourceTbctrCMPBInc',    obj.p_SOCB_Mix_CMPBInc, ...
                        'Enable_SOCBMixedSourceTbctrCMPBDec',    obj.p_SOCB_Mix_CMPBDec, ...
                        'Enable_SOCBMixedSourceTbctrCMPCInc',    obj.p_SOCB_Mix_CMPCInc, ...
                        'Enable_SOCBMixedSourceTbctrCMPCDec',    obj.p_SOCB_Mix_CMPCDec, ...
                        'Enable_SOCBMixedSourceTbctrCMPDInc',    obj.p_SOCB_Mix_CMPDInc, ...
                        'Enable_SOCBMixedSourceTbctrCMPDDec',    obj.p_SOCB_Mix_CMPDDec, ...
                        'Enable_SOCBMixedSourceDCxEVT1',         obj.p_SOCB_Mix_DCxEVT1, ...
                        'SOCB_TriggerEventCount',                obj.p_SOCB_EvCount, ...
                        'Enable_SOCBTriggerEventCountInit',      obj.p_En_SOCB_EvCountInit, ...
                        'SOCBTriggerInitValue',                  obj.p_SOCB_EvCountInit, ...
                        'SOCB_ForceInterruptEvent',              obj.p_Force_SOCB);
                    coder.cstructname(et,'EventTriggerStruct','extern','HeaderFile','MW_EPWM.h');
                    coder.ceval('epwm_event_trigger_setup', coder.ref(et));
                end
                if (obj.p_En_HRPWM)
                    % HRPWM struct
                    hr = struct(...
                        'base',                               obj.baseaddr, ...
                        'Enable_HRPWMSupport',                obj.p_En_HRPWM, ...
                        'Enable_AutomaticHRMSTEPScaling',     obj.p_En_Auto_HRMSTEP, ...
                        'Enable_SFOLibrary',                  obj.p_En_SFO, ...
                        'ControlModeChannelA',                obj.p_CtrlModeA, ...
                        'ControlModeChannelB',                obj.p_CtrlModeB, ...
                        'hrPhaseCount',                       obj.p_HR_Phase, ...
                        'HRPWMSyncSource',                    obj.p_HRPWM_SyncSrc, ...
                        'HighResolutionPhaseEnable',          obj.p_HR_Phase_En, ...
                        'ChannelAEdgeMode',                   obj.p_ChA_EdgeMode, ...
                        'HighResolutionCMPA',                 obj.p_HR_CMPA, ...
                        'CMPAHRLoadEvent',                    obj.p_CMPA_HR_LoadEv, ...
                        'ChannelBEdgeMode',                   obj.p_ChB_EdgeMode, ...
                        'HighResolutionCMPB',                 obj.p_HR_CMPB, ...
                        'CMPBHRLoadEvent',                    obj.p_CMPB_HR_LoadEv, ...
                        'Enable_HRPWMHighResolutionPeriodLoad', obj.p_En_HR_Period, ...
                        'hrPeriodCount',                      obj.p_HR_Period, ...
                        'DeadbandEdgeMode',                   obj.p_DB_EdgeMode, ...
                        'hrREDDelay',                         obj.p_HR_RED, ...
                        'REDLoadMode',                        obj.p_RED_HR_LoadEv, ...
                        'Swap_AB_Outputs',                    obj.p_Swap_AB, ...
                        'EPWMxBOutputPath',                   obj.p_XB_OutSel, ...
                        'hrFEDDelay',                         obj.p_HR_FED, ...
                        'FEDLoadMode',                        obj.p_FED_HR_LoadEv, ...
                        'MEP_SCALE',                          obj.p_MEP_Scale);
                    coder.cstructname(hr,'HRPWMStruct','extern','HeaderFile','MW_EPWM.h');
                    coder.ceval('epwm_hrpwm_setup', coder.ref(hr));
                end

                %% XCMP Setup - individual register writes then config struct
                if obj.p_En_XCMP
                    % Active set (offsets 0..28)
                    if isequal(obj.SpecifyXCMPActive, 'Specify via Input Port')
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(0),  obj.p_XCMP1_Active_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(4),  obj.p_XCMP2_Active_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(8),  obj.p_XCMP3_Active_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(12), obj.p_XCMP4_Active_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(16), obj.p_XCMP5_Active_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(20), obj.p_XCMP6_Active_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(24), obj.p_XCMP7_Active_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(28), obj.p_XCMP8_Active_Init);
                    else
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(0),  obj.p_XCMP1_Active);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(4),  obj.p_XCMP2_Active);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(8),  obj.p_XCMP3_Active);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(12), obj.p_XCMP4_Active);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(16), obj.p_XCMP5_Active);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(20), obj.p_XCMP6_Active);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(24), obj.p_XCMP7_Active);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(28), obj.p_XCMP8_Active);
                    end
                end
                if obj.p_En_XCMP && (obj.p_Shadow_Level >= uint16(1))
                    % Shadow1 set (offsets 128..156)
                    if isequal(obj.SpecifyXCMPShadow1, 'Specify via Input Port')
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(128), obj.p_XCMP1_Shdw1_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(132), obj.p_XCMP2_Shdw1_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(136), obj.p_XCMP3_Shdw1_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(140), obj.p_XCMP4_Shdw1_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(144), obj.p_XCMP5_Shdw1_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(148), obj.p_XCMP6_Shdw1_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(152), obj.p_XCMP7_Shdw1_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(156), obj.p_XCMP8_Shdw1_Init);
                    else
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(128), obj.p_XCMP1_Shdw1);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(132), obj.p_XCMP2_Shdw1);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(136), obj.p_XCMP3_Shdw1);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(140), obj.p_XCMP4_Shdw1);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(144), obj.p_XCMP5_Shdw1);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(148), obj.p_XCMP6_Shdw1);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(152), obj.p_XCMP7_Shdw1);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(156), obj.p_XCMP8_Shdw1);
                    end
                end
                if obj.p_En_XCMP && (obj.p_Shadow_Level >= uint16(2))
                    % Shadow2 set (offsets 256..284)
                    if isequal(obj.SpecifyXCMPShadow2, 'Specify via Input Port')
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(256), obj.p_XCMP1_Shdw2_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(260), obj.p_XCMP2_Shdw2_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(264), obj.p_XCMP3_Shdw2_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(268), obj.p_XCMP4_Shdw2_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(272), obj.p_XCMP5_Shdw2_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(276), obj.p_XCMP6_Shdw2_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(280), obj.p_XCMP7_Shdw2_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(284), obj.p_XCMP8_Shdw2_Init);
                    else
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(256), obj.p_XCMP1_Shdw2);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(260), obj.p_XCMP2_Shdw2);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(264), obj.p_XCMP3_Shdw2);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(268), obj.p_XCMP4_Shdw2);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(272), obj.p_XCMP5_Shdw2);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(276), obj.p_XCMP6_Shdw2);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(280), obj.p_XCMP7_Shdw2);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(284), obj.p_XCMP8_Shdw2);
                    end
                end
                if obj.p_En_XCMP && (obj.p_Shadow_Level >= uint16(3))
                    % Shadow3 set (offsets 384..412)
                    if isequal(obj.SpecifyXCMPShadow3, 'Specify via Input Port')
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(384), obj.p_XCMP1_Shdw3_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(388), obj.p_XCMP2_Shdw3_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(392), obj.p_XCMP3_Shdw3_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(396), obj.p_XCMP4_Shdw3_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(400), obj.p_XCMP5_Shdw3_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(404), obj.p_XCMP6_Shdw3_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(408), obj.p_XCMP7_Shdw3_Init);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(412), obj.p_XCMP8_Shdw3_Init);
                    else
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(384), obj.p_XCMP1_Shdw3);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(388), obj.p_XCMP2_Shdw3);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(392), obj.p_XCMP3_Shdw3);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(396), obj.p_XCMP4_Shdw3);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(400), obj.p_XCMP5_Shdw3);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(404), obj.p_XCMP6_Shdw3);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(408), obj.p_XCMP7_Shdw3);
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(412), obj.p_XCMP8_Shdw3);
                    end
                end
                if obj.p_En_XCMP
                    % epwm_xcmp_setup - configures XCMP mode, split, allocate, AQ actions, XMIN/XMAX/XTBPRD
                    xcmp_s = struct(...
                        'base',                       obj.baseaddr, ...
                        'instance',                   obj.module_instance, ...
                        'enable_XCMP',                obj.p_En_XCMP, ...
                        'enable_Split',               obj.p_En_Split_XCMP, ...
                        'xcmp_cmpa',                  obj.p_Alloc_XCMP_CMPA, ...
                        'xcmp_cmpb',                  obj.p_Alloc_XCMP_CMPB, ...
                        'load_mode',                  obj.p_Load_Mode, ...
                        'shadow_level',               obj.p_Shadow_Level, ...
                        'shadow_register_load_once',  obj.p_Shdw_Load_Once, ...
                        'rpt_cnt_shdw_buffer2',       obj.p_Rpt_Cnt_Shdw2, ...
                        'rpt_cnt_shdw_buffer3',       obj.p_Rpt_Cnt_Shdw3, ...
                        'xcmp1_active',               obj.p_XCMP1_Active, ...
                        'xcmp2_active',               obj.p_XCMP2_Active, ...
                        'xcmp3_active',               obj.p_XCMP3_Active, ...
                        'xcmp4_active',               obj.p_XCMP4_Active, ...
                        'xcmp5_active',               obj.p_XCMP5_Active, ...
                        'xcmp6_active',               obj.p_XCMP6_Active, ...
                        'xcmp7_active',               obj.p_XCMP7_Active, ...
                        'xcmp8_active',               obj.p_XCMP8_Active, ...
                        'xcmp1_shadow1',              obj.p_XCMP1_Shdw1, ...
                        'xcmp2_shadow1',              obj.p_XCMP2_Shdw1, ...
                        'xcmp3_shadow1',              obj.p_XCMP3_Shdw1, ...
                        'xcmp4_shadow1',              obj.p_XCMP4_Shdw1, ...
                        'xcmp5_shadow1',              obj.p_XCMP5_Shdw1, ...
                        'xcmp6_shadow1',              obj.p_XCMP6_Shdw1, ...
                        'xcmp7_shadow1',              obj.p_XCMP7_Shdw1, ...
                        'xcmp8_shadow1',              obj.p_XCMP8_Shdw1, ...
                        'xcmp1_shadow2',              obj.p_XCMP1_Shdw2, ...
                        'xcmp2_shadow2',              obj.p_XCMP2_Shdw2, ...
                        'xcmp3_shadow2',              obj.p_XCMP3_Shdw2, ...
                        'xcmp4_shadow2',              obj.p_XCMP4_Shdw2, ...
                        'xcmp5_shadow2',              obj.p_XCMP5_Shdw2, ...
                        'xcmp6_shadow2',              obj.p_XCMP6_Shdw2, ...
                        'xcmp7_shadow2',              obj.p_XCMP7_Shdw2, ...
                        'xcmp8_shadow2',              obj.p_XCMP8_Shdw2, ...
                        'xcmp1_shadow3',              obj.p_XCMP1_Shdw3, ...
                        'xcmp2_shadow3',              obj.p_XCMP2_Shdw3, ...
                        'xcmp3_shadow3',              obj.p_XCMP3_Shdw3, ...
                        'xcmp4_shadow3',              obj.p_XCMP4_Shdw3, ...
                        'xcmp5_shadow3',              obj.p_XCMP5_Shdw3, ...
                        'xcmp6_shadow3',              obj.p_XCMP6_Shdw3, ...
                        'xcmp7_shadow3',              obj.p_XCMP7_Shdw3, ...
                        'xcmp8_shadow3',              obj.p_XCMP8_Shdw3, ...
                        'xtbprd_active',              uint16(obj.p_XTBPRD_Active), ...
                        'xtbprd_shadow1',             uint16(obj.p_XTBPRD_Shdw1), ...
                        'xtbprd_shadow2',             uint16(obj.p_XTBPRD_Shdw2), ...
                        'xtbprd_shadow3',             uint16(obj.p_XTBPRD_Shdw3), ...
                        'xmin_active',                uint16(obj.p_XMIN_Active), ...
                        'xmax_active',                uint16(obj.p_XMAX_Active), ...
                        'xmin_shadow1',               uint16(obj.p_XMIN_Shdw1), ...
                        'xmax_shadow1',               uint16(obj.p_XMAX_Shdw1), ...
                        'xmin_shadow2',               uint16(obj.p_XMIN_Shdw2), ...
                        'xmax_shadow2',               uint16(obj.p_XMAX_Shdw2), ...
                        'xmin_shadow3',               uint16(obj.p_XMIN_Shdw3), ...
                        'xmax_shadow3',               uint16(obj.p_XMAX_Shdw3), ...
                        'epwmxa_tbctr_xcmp1_active',  obj.p_AQ_XA_XCMP1_Act, ...
                        'epwmxa_tbctr_xcmp2_active',  obj.p_AQ_XA_XCMP2_Act, ...
                        'epwmxa_tbctr_xcmp3_active',  obj.p_AQ_XA_XCMP3_Act, ...
                        'epwmxa_tbctr_xcmp4_active',  obj.p_AQ_XA_XCMP4_Act, ...
                        'epwmxa_tbctr_xcmp5_active',  obj.p_AQ_XA_XCMP5_Act, ...
                        'epwmxa_tbctr_xcmp6_active',  obj.p_AQ_XA_XCMP6_Act, ...
                        'epwmxa_tbctr_xcmp7_active',  obj.p_AQ_XA_XCMP7_Act, ...
                        'epwmxa_tbctr_xcmp8_active',  obj.p_AQ_XA_XCMP8_Act, ...
                        'epwmxb_tbctr_xcmp5_active',  obj.p_AQ_XB_XCMP5_Act, ...
                        'epwmxb_tbctr_xcmp6_active',  obj.p_AQ_XB_XCMP6_Act, ...
                        'epwmxb_tbctr_xcmp7_active',  obj.p_AQ_XB_XCMP7_Act, ...
                        'epwmxb_tbctr_xcmp8_active',  obj.p_AQ_XB_XCMP8_Act, ...
                        'epwmxa_tbctr_xcmp1_shadow1', obj.p_AQ_XA_XCMP1_S1, ...
                        'epwmxa_tbctr_xcmp2_shadow1', obj.p_AQ_XA_XCMP2_S1, ...
                        'epwmxa_tbctr_xcmp3_shadow1', obj.p_AQ_XA_XCMP3_S1, ...
                        'epwmxa_tbctr_xcmp4_shadow1', obj.p_AQ_XA_XCMP4_S1, ...
                        'epwmxa_tbctr_xcmp5_shadow1', obj.p_AQ_XA_XCMP5_S1, ...
                        'epwmxa_tbctr_xcmp6_shadow1', obj.p_AQ_XA_XCMP6_S1, ...
                        'epwmxa_tbctr_xcmp7_shadow1', obj.p_AQ_XA_XCMP7_S1, ...
                        'epwmxa_tbctr_xcmp8_shadow1', obj.p_AQ_XA_XCMP8_S1, ...
                        'epwmxb_tbctr_xcmp5_shadow1', obj.p_AQ_XB_XCMP5_S1, ...
                        'epwmxb_tbctr_xcmp6_shadow1', obj.p_AQ_XB_XCMP6_S1, ...
                        'epwmxb_tbctr_xcmp7_shadow1', obj.p_AQ_XB_XCMP7_S1, ...
                        'epwmxb_tbctr_xcmp8_shadow1', obj.p_AQ_XB_XCMP8_S1, ...
                        'epwmxa_tbctr_xcmp1_shadow2', obj.p_AQ_XA_XCMP1_S2, ...
                        'epwmxa_tbctr_xcmp2_shadow2', obj.p_AQ_XA_XCMP2_S2, ...
                        'epwmxa_tbctr_xcmp3_shadow2', obj.p_AQ_XA_XCMP3_S2, ...
                        'epwmxa_tbctr_xcmp4_shadow2', obj.p_AQ_XA_XCMP4_S2, ...
                        'epwmxa_tbctr_xcmp5_shadow2', obj.p_AQ_XA_XCMP5_S2, ...
                        'epwmxa_tbctr_xcmp6_shadow2', obj.p_AQ_XA_XCMP6_S2, ...
                        'epwmxa_tbctr_xcmp7_shadow2', obj.p_AQ_XA_XCMP7_S2, ...
                        'epwmxa_tbctr_xcmp8_shadow2', obj.p_AQ_XA_XCMP8_S2, ...
                        'epwmxb_tbctr_xcmp5_shadow2', obj.p_AQ_XB_XCMP5_S2, ...
                        'epwmxb_tbctr_xcmp6_shadow2', obj.p_AQ_XB_XCMP6_S2, ...
                        'epwmxb_tbctr_xcmp7_shadow2', obj.p_AQ_XB_XCMP7_S2, ...
                        'epwmxb_tbctr_xcmp8_shadow2', obj.p_AQ_XB_XCMP8_S2, ...
                        'epwmxa_tbctr_xcmp1_shadow3', obj.p_AQ_XA_XCMP1_S3, ...
                        'epwmxa_tbctr_xcmp2_shadow3', obj.p_AQ_XA_XCMP2_S3, ...
                        'epwmxa_tbctr_xcmp3_shadow3', obj.p_AQ_XA_XCMP3_S3, ...
                        'epwmxa_tbctr_xcmp4_shadow3', obj.p_AQ_XA_XCMP4_S3, ...
                        'epwmxa_tbctr_xcmp5_shadow3', obj.p_AQ_XA_XCMP5_S3, ...
                        'epwmxa_tbctr_xcmp6_shadow3', obj.p_AQ_XA_XCMP6_S3, ...
                        'epwmxa_tbctr_xcmp7_shadow3', obj.p_AQ_XA_XCMP7_S3, ...
                        'epwmxa_tbctr_xcmp8_shadow3', obj.p_AQ_XA_XCMP8_S3, ...
                        'epwmxb_tbctr_xcmp5_shadow3', obj.p_AQ_XB_XCMP5_S3, ...
                        'epwmxb_tbctr_xcmp6_shadow3', obj.p_AQ_XB_XCMP6_S3, ...
                        'epwmxb_tbctr_xcmp7_shadow3', obj.p_AQ_XB_XCMP7_S3, ...
                        'epwmxb_tbctr_xcmp8_shadow3', obj.p_AQ_XB_XCMP8_S3);
                    coder.cstructname(xcmp_s, 'XCMPStruct', 'extern', 'HeaderFile', 'MW_EPWM.h');
                    coder.ceval('epwm_xcmp_setup', coder.ref(xcmp_s));
                end

                if obj.p_En_DE
                    % Diode Emulation struct
                    de = struct(...
                        'base',                obj.baseaddr, ...
                        'Enable_DE_Mode',      obj.p_En_DE, ...
                        'de_mode',             obj.p_DE_Mode, ...
                        'delay',               obj.p_DE_Delay, ...
                        'decompsel_triph',     obj.p_TRIPH, ...
                        'decompsel_tripl',     obj.p_TRIPL, ...
                        'PWMA_Signal_DE_Mode', obj.p_PWMA_DE_Mode, ...
                        'Trip_ChannelA',       obj.p_Trip_ChA, ...
                        'PWMB_Signal_DE_Mode', obj.p_PWMB_DE_Mode, ...
                        'Trip_ChannelB',       obj.p_Trip_ChB, ...
                        'bypass_de_pwm',       obj.p_Bypass_DE, ...
                        'Force_DEACTIVE',      obj.p_Force_DEACTIVE, ...
                        'Enable_Trip_Monitor', obj.p_En_Trip_Mon, ...
                        'de_monitor_threshold',obj.p_DE_Mon_Thresh, ...
                        'dec_step_size',       obj.p_Dec_Step, ...
                        'inc_step_size',       obj.p_Inc_Step);
                    coder.cstructname(de,'DiodeEmulation_Struct','extern','HeaderFile','MW_EPWM.h');
                    coder.ceval('epwm_diode_emulation_setup', coder.ref(de));
                end

                % MDL / ICL / Global Load only on devices that support them
                if obj.hasMDL_ICL_GL()
                    % Minimum Deadband struct
                    mdl = struct(...
                        'base',                        obj.baseaddr, ...
                        'enable_MDLA',                 obj.p_En_MDLA, ...
                        'Ref_signal_MDLA',             obj.p_Ref_MDLA, ...
                        'Invert_RefSignal_BlockA',     obj.p_Inv_Ref_A, ...
                        'Delay_PWMA',                  obj.p_Delay_PWMA, ...
                        'Blocking_signal_PWMA',        obj.p_Block_PWMA, ...
                        'Blocking_signal_AND_OR_PWMA', obj.p_Block_AND_OR_PWMA, ...
                        'Enable_MDLB',                 obj.p_En_MDLB, ...
                        'Ref_signal_MDLB',             obj.p_Ref_MDLB, ...
                        'Invert_Ref_signal_BlockB',    obj.p_Inv_Ref_B, ...
                        'Delay_PWMB',                  obj.p_Delay_PWMB, ...
                        'Blocking_signal_PWMB',        obj.p_Block_PWMB, ...
                        'Blocking_signal_AND_OR_PWMB', obj.p_Block_AND_OR_PWMB);
                    coder.cstructname(mdl,'MinimumDeadband_Struct','extern','HeaderFile','MW_EPWM.h');
                    coder.ceval('epwm_minimum_deadband_setup', coder.ref(mdl));

                    % Illegal Combo Logic struct - unpack 8-bit LUT packed fields
                    icl_blockA = bitand(bitshift(obj.p_BlockA_LUT, -(0:7)), uint32(1));
                    icl_blockB = bitand(bitshift(obj.p_BlockB_LUT, -(0:7)), uint32(1));
                    icl = struct(...
                        'base',        obj.baseaddr, ...
                        'enable_iclA', obj.p_En_ICLA, ...
                        'IN3_BlockA',  obj.p_IN3_A, ...
                        'BlockA000',   logical(icl_blockA(1)), ...
                        'BlockA001',   logical(icl_blockA(2)), ...
                        'BlockA010',   logical(icl_blockA(3)), ...
                        'BlockA011',   logical(icl_blockA(4)), ...
                        'BlockA100',   logical(icl_blockA(5)), ...
                        'BlockA101',   logical(icl_blockA(6)), ...
                        'BlockA110',   logical(icl_blockA(7)), ...
                        'BlockA111',   logical(icl_blockA(8)), ...
                        'enable_iclB', obj.p_En_ICLB, ...
                        'IN3_blockB',  obj.p_IN3_B, ...
                        'BlockB000',   logical(icl_blockB(1)), ...
                        'BlockB001',   logical(icl_blockB(2)), ...
                        'BlockB010',   logical(icl_blockB(3)), ...
                        'BlockB011',   logical(icl_blockB(4)), ...
                        'BlockB100',   logical(icl_blockB(5)), ...
                        'BlockB101',   logical(icl_blockB(6)), ...
                        'BlockB110',   logical(icl_blockB(7)), ...
                        'BlockB111',   logical(icl_blockB(8)));
                    coder.cstructname(icl,'IllegalComboLogic_Struct','extern','HeaderFile','MW_EPWM.h');
                    coder.ceval('epwm_illegal_combo_logic_setup', coder.ref(icl));
                end

                % Global Load setup - triggers SOC_setEpwmTbClk(instance, true)
                gl = struct(...
                    'base',                          obj.baseaddr, ...
                    'instance',                      obj.module_instance, ...
                    'EnableGlobalShadowtoActiveLoad', obj.p_En_GL, ...
                    'GlobalLoadPulseSelection',       obj.p_GL_PulseSel, ...
                    'GlobalLoadStrobePeriod',         obj.p_GL_StrobePer, ...
                    'EnableOneShot',                  obj.p_En_OneShot, ...
                    'EnableReloadOneShotMode',         obj.p_En_Reload_OS, ...
                    'EnableForceLoadEvent',            obj.p_Force_Load, ...
                    'CurrentLink',                    obj.p_GL_PWM_Link);
                coder.cstructname(gl, 'GlobalLoad_Struct', 'extern', 'HeaderFile', 'MW_EPWM.h');
                coder.ceval('epwm_global_load_setup', coder.ref(gl));
            end
        end

        function stepImpl(obj, p1, p2, p3, p4, p5, p6, p7, p8, p9)
            % stepImpl  Per-sample runtime register updates.
            %
            % All 9 inputs are always present. Ground blocks inside EPWM_W1
            % provide constant 0 for any port not switched to Inport by MaskInit.
            %
            % Port map:
            %   p1 = TimerPeriod  (used when SpecifyTimerPeriod = 'Input Port')
            %   p2 = CMPA         (used when SpecifyCMPAVia     = 'Input Port')
            %   p3 = CMPB         (used when SpecifyCMPBVia     = 'Input Port')
            %   p4 = CMPC         (used when SpecifyCMPCVia     = 'Input Port')
            %   p5 = CMPD         (used when SpecifyCMPDVia     = 'Input Port')
            %   p6 = XCMPActive   (used when SpecifyXCMPActive  = 'Input Port')
            %   p7 = XCMPShadow1  (used when SpecifyXCMPShadow1 = 'Input Port')
            %   p8 = XCMPShadow2  (used when SpecifyXCMPShadow2 = 'Input Port')
            %   p9 = XCMPShadow3  (used when SpecifyXCMPShadow3 = 'Input Port')
            %
            % In simulation: no-op (peripheral not accessible from MATLAB).
            % In code generation: writes the runtime-tunable values to the
            % peripheral registers via EPWM_setCounterCompareValue() and
            % EPWM_setTimeBasePeriod() C driver calls.
            if isempty(coder.target)
                % Simulation - no hardware access
            else
                % Timer Period: use input port value if enabled, else dialog value
                if strcmp(obj.SpecifyTimerPeriod, 'Input Port')
                    coder.ceval('EPWM_setTimeBasePeriod', obj.baseaddr, p1);
                end

                % CMPA
                if strcmp(obj.SpecifyCMPAVia, 'Input Port')
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPAModule, p2);
                end

                % CMPB
                if strcmp(obj.SpecifyCMPBVia, 'Input Port')
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPBModule, p3);
                end

                % CMPC
                if strcmp(obj.SpecifyCMPCVia, 'Input Port')
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPCModule, p4);
                end

                % CMPD
                if strcmp(obj.SpecifyCMPDVia, 'Input Port')
                    coder.ceval('EPWM_setCounterCompareValue', obj.baseaddr, obj.p_CounterCMPDModule, p5);
                end

                % XCMP Active (port p6 is 1x8 array)
                if obj.p_En_XCMP
                    if strcmp(obj.SpecifyXCMPActive, 'Specify via Input Port')
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(0),  p6(1));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(4),  p6(2));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(8),  p6(3));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(12), p6(4));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(16), p6(5));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(20), p6(6));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(24), p6(7));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(28), p6(8));
                    end
                    % XCMP Shadow1 (port p7 is 1x8 array)
                    if strcmp(obj.SpecifyXCMPShadow1, 'Specify via Input Port')
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(128), p7(1));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(132), p7(2));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(136), p7(3));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(140), p7(4));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(144), p7(5));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(148), p7(6));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(152), p7(7));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(156), p7(8));
                    end
                    % XCMP Shadow2 (port p8 is 1x8 array)
                    if strcmp(obj.SpecifyXCMPShadow2, 'Specify via Input Port')
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(256), p8(1));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(260), p8(2));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(264), p8(3));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(268), p8(4));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(272), p8(5));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(276), p8(6));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(280), p8(7));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(284), p8(8));
                    end
                    % XCMP Shadow3 (port p9 is 1x8 array)
                    if strcmp(obj.SpecifyXCMPShadow3, 'Specify via Input Port')
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(384), p9(1));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(388), p9(2));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(392), p9(3));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(396), p9(4));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(400), p9(5));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(404), p9(6));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(408), p9(7));
                        coder.ceval('EPWM_setXCMPRegValue', obj.baseaddr, uint16(412), p9(8));
                    end
                end

                % Only call epwm_step if there is runtime work to do:
                % phase shift, HRPWM updates, XCMP shadow load, or OST trip clear.
                % When all dialog-box mode with no HRPWM/XCMP, epwm_step is a no-op
                % and calling it every step wastes cycles and can interfere with
                % the EPWM interrupt event counter.
                needsStep = obj.p_Phase_Shift_Load_En || obj.p_En_HRPWM || ...
                    (obj.p_En_XCMP && obj.p_Shadow_Level ~= uint16(0)) || ...
                    obj.p_OS_TZ1 || obj.p_OS_TZ2 || obj.p_OS_TZ3 || ...
                    obj.p_OS_TZ4 || obj.p_OS_TZ5 || obj.p_OS_TZ6 || ...
                    obj.p_OS_DCAEVT1 || obj.p_OS_DCBEVT1;
                if needsStep
                    epwm_step_s = struct(...
                        'base',                           obj.baseaddr, ...
                        'counterMode',                    obj.p_CounterMode, ...
                        'phaseShiftLoadEnable',           obj.p_Phase_Shift_Load_En, ...
                        'phaseCount',                     obj.p_Phase_Shift_Value, ...
                        'HighResolutionCMPA',             obj.p_HR_CMPA, ...
                        'HighResolutionCMPB',             obj.p_HR_CMPB, ...
                        'Enable_HRPWMSupport',            obj.p_En_HRPWM, ...
                        'ChannelAEdgeMode',               obj.p_ChA_EdgeMode, ...
                        'ChannelBEdgeMode',               obj.p_ChB_EdgeMode, ...
                        'ControlModeChannelA',            obj.p_CtrlModeA, ...
                        'ControlModeChannelB',            obj.p_CtrlModeB, ...
                        'hrPhaseCount',                   obj.p_HR_Phase, ...
                        'HighResolutionPhaseEnable',      obj.p_HR_Phase_En, ...
                        'Enable_HRPWMHighResolutionPeriodLoad', obj.p_En_HR_Period, ...
                        'hrPeriodCount',                  obj.p_HR_Period, ...
                        'Enable_AutomaticHRMSTEPScaling', obj.p_En_Auto_HRMSTEP, ...
                        'Enable_SFOLibrary',              obj.p_En_SFO, ...
                        'Enable_XCMP',                    obj.p_En_XCMP, ...
                        'shadow_level',                   obj.p_Shadow_Level);
                    coder.cstructname(epwm_step_s,'EPWMStepStruct','extern','HeaderFile','MW_EPWM.h');
                    coder.ceval('epwm_step', coder.ref(epwm_step_s));
                end
            end
        end

        function releaseImpl(obj)
            % releaseImpl  De-initialize the EPWM peripheral when model stops.
            % Calls epwm_release() via coder.ceval() during code generation only.
            if ~isempty(coder.target)
                rel = struct('base', obj.baseaddr);
                coder.cstructname(rel,'EPWMReleaseStruct','extern','HeaderFile','MW_EPWM.h');
                coder.ceval('epwm_release', coder.ref(rel));
            end
        end

        function num = getNumInputsImpl(~)
            num = 9;
        end

        function num = getNumOutputsImpl(~)
            num = 0;
        end

        function varargout = getInputNamesImpl(~)
            varargout{1} = 'TimerPeriod';
            varargout{2} = 'CMPA';
            varargout{3} = 'CMPB';
            varargout{4} = 'CMPC';
            varargout{5} = 'CMPD';
            varargout{6} = 'XCMPActive';
            varargout{7} = 'XCMPShadow1';
            varargout{8} = 'XCMPShadow2';
            varargout{9} = 'XCMPShadow3';
        end

        function icon = getIconImpl(~)
            icon = {'EPWM','Core'}; % Overridden by subclass
        end

    end


    methods (Abstract, Access = protected)
        % Subclasses must implement these device-specific methods
        tf = hasMDL_ICL_GL(obj)
        % hasMDL_ICL_GL  Return true if device has MDL+ICL+GlobalLoad sections.
        % AM263PX and AM261X return true. AM263X returns false.
    end

    methods (Static, Access = protected)
        function simMode = getSimulateUsingImpl(~)
            simMode = 'Interpreted execution';
        end

        function tf = showSimulateUsingImpl(~)
            tf = false;
        end
        function header = getHeaderImpl()
            header = matlab.system.display.Header(...
                'Title', 'EPWM (Core)', ...
                'Text',  'Internal block. Configure via the outer masked subsystem.', ...
                'ShowSourceLink', false);
        end
        function help = getHelpImpl(); help = ''; end
        function s    = getAllHelpSections(); s = []; end
    end

    methods (Static)
        function b = isSupportedContext(ctx)
            b = ctx.isCodeGenTarget('rtw');
        end

        function updateBuildInfo(buildInfo, ctx)
            if ctx.isCodeGenTarget('rtw')
                srcDir     = fullfile(fileparts(mfilename('fullpath')),'src');
                includeDir = fullfile(fileparts(mfilename('fullpath')),'include');
                addIncludePaths(buildInfo, includeDir);
                addIncludeFiles(buildInfo, 'MW_EPWM.h', includeDir);
                addSourceFiles(buildInfo, 'MW_EPWM.c', srcDir);
            end
        end
    end
end

