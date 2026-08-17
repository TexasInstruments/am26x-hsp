function ret = ADC_AM26X_triggerSourceToEnum(src)
% Initialize the output with the default fallback value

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

switch src
    case 'Software Source', ret = uint32(0x00);
    case 'RTI Timer0',       ret = uint32(0x01);
    case 'RTI Timer1',       ret = uint32(0x02);
    case 'RTI Timer2',       ret = uint32(0x03);
    case 'RTI Timer3',       ret = uint32(0x04);
    case 'Input XBAR Out5',  ret = uint32(0x05);

        % EPWM0 to EPWM7
    case 'EPWM0 SOCA',       ret = uint32(0x08);
    case 'EPWM0 SOCB',       ret = uint32(0x09);
    case 'EPWM1 SOCA',       ret = uint32(0x0A);
    case 'EPWM1 SOCB',       ret = uint32(0x0B);
    case 'EPWM2 SOCA',       ret = uint32(0x0C);
    case 'EPWM2 SOCB',       ret = uint32(0x0D);
    case 'EPWM3 SOCA',       ret = uint32(0x0E);
    case 'EPWM3 SOCB',       ret = uint32(0x0F);
    case 'EPWM4 SOCA',       ret = uint32(0x10);
    case 'EPWM4 SOCB',       ret = uint32(0x11);
    case 'EPWM5 SOCA',       ret = uint32(0x12);
    case 'EPWM5 SOCB',       ret = uint32(0x13);
    case 'EPWM6 SOCA',       ret = uint32(0x14);
    case 'EPWM6 SOCB',       ret = uint32(0x15);
    case 'EPWM7 SOCA',       ret = uint32(0x16);
    case 'EPWM7 SOCB',       ret = uint32(0x17);

        % EPWM8 to EPWM15
    case 'EPWM8 SOCA',       ret = uint32(0x18);
    case 'EPWM8 SOCB',       ret = uint32(0x19);
    case 'EPWM9 SOCA',       ret = uint32(0x1A);
    case 'EPWM9 SOCB',       ret = uint32(0x1B);
    case 'EPWM10 SOCA',      ret = uint32(0x1C);
    case 'EPWM10 SOCB',      ret = uint32(0x1D);
    case 'EPWM11 SOCA',      ret = uint32(0x1E);
    case 'EPWM11 SOCB',      ret = uint32(0x1F);
    case 'EPWM12 SOCA',      ret = uint32(0x20);
    case 'EPWM12 SOCB',      ret = uint32(0x21);
    case 'EPWM13 SOCA',      ret = uint32(0x22);
    case 'EPWM13 SOCB',      ret = uint32(0x23);
    case 'EPWM14 SOCA',      ret = uint32(0x24);
    case 'EPWM14 SOCB',      ret = uint32(0x25);
    case 'EPWM15 SOCA',      ret = uint32(0x26);
    case 'EPWM15 SOCB',      ret = uint32(0x27);

        % EPWM16 to EPWM23
    case 'EPWM16 SOCA',      ret = uint32(0x28);
    case 'EPWM16 SOCB',      ret = uint32(0x29);
    case 'EPWM17 SOCA',      ret = uint32(0x2A);
    case 'EPWM17 SOCB',      ret = uint32(0x2B);
    case 'EPWM18 SOCA',      ret = uint32(0x2C);
    case 'EPWM18 SOCB',      ret = uint32(0x2D);
    case 'EPWM19 SOCA',      ret = uint32(0x2E);
    case 'EPWM19 SOCB',      ret = uint32(0x2F);
    case 'EPWM20 SOCA',      ret = uint32(0x30);
    case 'EPWM20 SOCB',      ret = uint32(0x31);
    case 'EPWM21 SOCA',      ret = uint32(0x32);
    case 'EPWM21 SOCB',      ret = uint32(0x33);
    case 'EPWM22 SOCA',      ret = uint32(0x34);
    case 'EPWM22 SOCB',      ret = uint32(0x35);
    case 'EPWM23 SOCA',      ret = uint32(0x36);
    case 'EPWM23 SOCB',      ret = uint32(0x37);

        % EPWM24 to EPWM31
    case 'EPWM24 SOCA',      ret = uint32(0x38);
    case 'EPWM24 SOCB',      ret = uint32(0x39);
    case 'EPWM25 SOCA',      ret = uint32(0x3A);
    case 'EPWM25 SOCB',      ret = uint32(0x3B);
    case 'EPWM26 SOCA',      ret = uint32(0x3C);
    case 'EPWM26 SOCB',      ret = uint32(0x3D);
    case 'EPWM27 SOCA',      ret = uint32(0x3E);
    case 'EPWM27 SOCB',      ret = uint32(0x3F);
    case 'EPWM28 SOCA',      ret = uint32(0x40);
    case 'EPWM28 SOCB',      ret = uint32(0x41);
    case 'EPWM29 SOCA',      ret = uint32(0x42);
    case 'EPWM29 SOCB',      ret = uint32(0x43);
    case 'EPWM30 SOCA',      ret = uint32(0x44);
    case 'EPWM30 SOCB',      ret = uint32(0x45);
    case 'EPWM31 SOCA',      ret = uint32(0x46);
    case 'EPWM31 SOCB',      ret = uint32(0x47);

        % ECAP0 to ECAP9
    case 'ECAP0 SOCEVT',     ret = uint32(0x48);
    case 'ECAP1 SOCEVT',     ret = uint32(0x49);
    case 'ECAP2 SOCEVT',     ret = uint32(0x4A);
    case 'ECAP3 SOCEVT',     ret = uint32(0x4B);
    case 'ECAP4 SOCEVT',     ret = uint32(0x4C);
    case 'ECAP5 SOCEVT',     ret = uint32(0x4D);
    case 'ECAP6 SOCEVT',     ret = uint32(0x4E);
    case 'ECAP7 SOCEVT',     ret = uint32(0x4F);
    case 'ECAP8 SOCEVT',     ret = uint32(0x50);
    case 'ECAP9 SOCEVT',     ret = uint32(0x51);
    case 'ECAP10 SOCEVT',     ret = uint32(0x52);
    case 'ECAP11 SOCEVT',     ret = uint32(0x53);
    case 'ECAP12 SOCEVT',     ret = uint32(0x54);
    case 'ECAP13 SOCEVT',     ret = uint32(0x55);
    case 'ECAP14 SOCEVT',     ret = uint32(0x56);
    case 'ECAP15 SOCEVT',     ret = uint32(0x57);
    case 'RTI Timer4',        ret = uint32(0x58);
    case 'RTI Timer5',        ret = uint32(0x59);
    case 'RTI Timer6',        ret = uint32(0x5A);
    case 'RTI Timer7',        ret = uint32(0x5B);
    case 'Repeater 0',        ret = uint32(0x7E);
    case 'Repeater 1',        ret = uint32(0x7F);

    otherwise
        % Replaces your "else" block if the string isn't matched
        ret = uint32(0x00);
end
end