/********************************************************************
 * Copyright (C) 2026 Texas Instruments Incorporated.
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

importPackage(Packages.com.ti.debug.engine.scripting);
importPackage(Packages.com.ti.ccstudio.scripting.environment);
importPackage(Packages.java.lang);
importPackage(Packages.java.io);

ccxmlPath = arguments[0];
binary = arguments[1];
core = arguments[2];

var script = ScriptingEnvironment.instance();
script.traceWrite("Begin scripting session");

script.traceWrite("Setting config...");
var debugServer = script.getServer("DebugServer.1");
debugServer.setConfig(ccxmlPath);
script.traceWrite("Config set");

script.traceWrite("Connecting R50...");
debugSession_r50 = debugServer.openSession(core);
debugSession_r50.target.connect();
script.traceWrite("Connected");

// Perform a standard CPU reset to clean out any legacy states
debugSession_r50.target.reset();

debugSession_r50.memory.loadProgram(binary);
script.traceWrite("Loaded the binary ...");

debugSession_r50.target.runAsynch();
script.traceWrite("Running application asynchronously...");

// 5. CRITICAL FIX: Delay disconnection to let the R5F pipeline clear
// R5F cores must copy vector tables and execute boot.asm before JTAG disconnects.
// Short delays cause the processor pipelines to lock up upon JTAG drop.
java.lang.Thread.sleep(3000);

// 6. Disconnect the target session safely without halting the CPU
debugSession_r50.target.disconnect();
script.traceWrite("Disconnected successfully. Core left running.");

// 7. CRITICAL FIX: Do NOT use debugSession.terminate() or debugServer.stop()!
// Terminating a DSS session forces a full cleanup cycle on the emulation probe,
// which pulses the JTAG reset pin and halts the target chip.
// Simply allow the script to exit naturally.
script.traceWrite("Script complete. Processor running in standalone mode.");


var dss = "C:/ti/ccs2050/ccs/ccs_base/scripting/bin";

