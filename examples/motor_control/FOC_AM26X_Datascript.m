% =============================================================================
% FOC_AM26X_Datascript.m
%
% Common Motor control parameter script for Simulink FOC model for all 3
% devices AM261x/AM263x/AM263Px
%
% Hardware:
%   MCU     : Texas Instruments AM261x/AM263x/AM263Px
%   Motor   : Teknic M-2310P-LN-04K PMSM
%   Inverter: DRV8323RH gate driver with 3-shunt current sensing
%
% Usage:
%   Run this script before opening or simulating the Simulink model.
%   All workspace variables are consumed directly by the model blocks.
%
% Dependencies:
%   Motor Control Blockset (mcb) toolbox

%  Copyright (C) 2025-2026 Texas Instruments Incorporated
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

%% ============================================================
%  1. PWM AND SAMPLE TIMES
% =============================================================
%% Set PWM Switching frequency
PWM_frequency 	= 20e3;    %Hz          // converter s/w freq
T_pwm           = 1/PWM_frequency;  %s  // PWM switching time period

%% Set Sample Times
Ts          	= T_pwm;        %sec        // Sample time for control system
Ts_simulink     = T_pwm/2;      %sec        // Simulation time step for model simulation
Ts_motor        = T_pwm/2;      %Sec        // Simulation time step for pmsm
Ts_inverter     = T_pwm/2;      %sec        // Simulation time step for inverter
Ts_speed        = 20*Ts;        %Sec        // Sample time for speed controller


%% ============================================================
%  2. DATA TYPE
% =============================================================
%% Set data type for controller & code-gen
%Uncomment the required datatype and comment out the other
%dataType = fixdt(1,32,24);    % Fixed point code-generation
dataType = 'single';

%% System Parameters // Hardware parameters

%% ============================================================
%  3. MOTOR PARAMETERS - Teknic M-2310P-LN-04K
% =============================================================
% Uses Motor Control Blockset built-in parameter set.
% Reference: https://www.teknic.com/model-info/M-2310P/

pmsm                = mcb.getPMSMParameters('Teknic2310P');

%% Open loop reference values
T_Ref_openLoop          = 1;                    % Sec // Time for open-loop start-up
Speed_openLoop_PU       = 0.1;                  % PU  // Per-Unit speed referene for open-loop start-up
Vd_Ref_openLoop_PU      = Speed_openLoop_PU;    % Use 1.2x for Dyno setup and 1x for others

%% Target & Inverter Parameters

target.model            = 'Texas Instruments AM261x/AM263x/AM263Px';          % TI LaunchPad E2 evaluation board
target.CPU_frequency    = 250e6;            % Hz  - Default R5 clock set up by gel scripts
target.PWM_frequency    = PWM_frequency;    % Hz  - Must match section 1
target.PWM_Counter_Period = target.CPU_frequency / (2 * target.PWM_frequency);
%      = 5000 counts (up-down counter)
target.ADC_Vref         = 3.3;             % V   - ADC reference voltage
target.ADC_MaxCount     = 4095;            %      - 12-bit ADC full scale


%% ============================================================
%  4. INVERTER PARAMETERS - DRV8323RH with 3-Shunt Sensing
% =============================================================

inverter                = mcb.getInverterParameters('BoostXL-DRV8305');
%% Callibration Section

% Enable automatic calibration of ADC offset for current measurement
inverter.ADCOffsetCalibEnable = 1;  % Enable: 1, Disable:0

% If automatic ADC offset calibration is disabled, uncomment and update the
% offset values below manually
% inverter.CtSensAOffset = 2295;      % ADC Offset for phase current A
% inverter.CtSensBOffset = 2286;      % ADC Offset for phase current B

% Update ADC Gain for DRV8305
if pmsm.I_rated < 5
    inverter.ADCGain = 4;   % ADC Range = +- 4.825A wrt 0-4095 counts
    inverter.SPI_Gain_Setting = 0x502A;

elseif pmsm.I_rated < 7
    inverter.ADCGain = 2;   % ADC Range = +- 9.650A wrt 0-4095 counts
    inverter.SPI_Gain_Setting = 0x5015;

else
    inverter.ADCGain = 1;   % ADC Range = +- 19.300A wrt 0-4095 counts
    inverter.SPI_Gain_Setting = 0x5000;

end

% Voltage output of inverter current sense circuit
inverter.ISenseVoltPerAmp = inverter.ISenseVoltPerAmp * inverter.ADCGain;

% Update ISenseMax according to set ADC gain
inverter.ISenseMax = inverter.ISenseMax /inverter.ADCGain;

% Max and min ADC counts for current sense offsets
inverter.CtSensOffsetMax = 2048; % Maximum permitted ADC counts for current sense offset
inverter.CtSensOffsetMin = 2048; % Minimum permitted ADC counts for current sense offset

%% ============================================================
%  5. DERIVED MOTOR CHARACTERISTICS
% =============================================================


%% Derive Characteristics
pmsm.N_base             = mcb.getMotorBaseSpeed(pmsm, inverter); % RPM

%% PU System details // Set base values for pu conversion

% Base values for per-unit normalisation
PU_System = mcb.getPUSystemParameters(pmsm, inverter);

%% Set Acceleration
acceleration = 20000/PU_System.N_base;                  % P.U/Sec // Maximum allowable acceleraton

%% Controller design // Get ballpark values!
PI_params = mcb.internal.SetControllerParameters(pmsm,inverter,PU_System,T_pwm,2*Ts,Ts_speed);

%% ============================================================
%  6. SENSORLESS OBSERVER - Sliding Mode Observer (SMO)
% =============================================================

% SMO parameters computed from motor electrical model and sample time
smo = mcb.computeSMOParameters(pmsm, Ts, PU_System);

%Updating delays for simulation
PI_params.delay_Currents    = 1; % No of samples delayed for current sensing

%% Displaying model variables
disp(pmsm);
disp(inverter);
disp(target);
disp(PU_System);
