function createProjectSpecFileAM261x(CGTInstallationDirectory, tokenName, TIDriverPath , projectName,  cgtVersion, outputFormat, linker_flags, compiler_flags, listofFiles, includeFiles, compiler_defines, linker_defines, configFile, ~, projectSpecfileName, processingUnit, ~, mainSrcDir, cgtPath, deviceID, ~, ~)

% CREATEPROJECTSPECFILE transforms the variables required for the .projectspec file for TI CCS project creation.
%
% PARAMETERS:
% tokenName - Macro for path replacement (e.g., 'MCUSDKINSTALLDIR').
% TIDriverPath  - Actual path value corresponding to the macro.
% projectName - Name of the CCS project.
% cgtVersion - Version of code generation tools.
% outputFormat - Desired output format for the project.
% linker_flags - Flags for the linking process.
% compiler_flags - Flags for the compilation process.
% listofFiles - List of source files to include.
% includeFiles - List of include directories.
% compiler_defines - Compiler-specific defines.
% linker_defines - Linker-specific defines.
% configFile - Configuration file for the project.
% Libraries - Libraries to link with the project.
% projectSpecfileName - Name of the output .projectspec file.
% processingUnit - Processing unit used (e.g., 'CortexM4').
% bootFromFlash - Flag indicating boot from flash (1 for true).
% mainSrcDir - Main source directory for the project.
% cgtPath - Path to code generation tools.
% deviceID - Identifier for the target device.
% targetHardwareInfo  - Data target specification.
% toolchain - Toolchain for code generation.

%  Copyright (C) 2026 Texas Instruments Incorporated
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

% Initialize the updated file lists
listOfSourceFiles = listofFiles;
endianness = 'little'; % little by default

% Add products attribute for SDK dependencies
products = 'sysconfig;MCU-PLUS-SDK-AM261X';

LibrariesWithMacro = '';

% Modifying the full path to the relative path with respect to the .projectSpec directory
% to incorporate the portability of the code across different users.
% This section converts absolute include paths to relative paths using the CCSProjectFolder macro.
% For example, if the include path is 'C:\Users\Username\Projects\MyProject\Include',
% and the CCS workspace is            'C:\Users\Username\Projects\MyProject\CCS_Project',
% the relative path becomes '..\Include', and the macro will be appended as '${CCSProjectFolder}\..\Include'.

replaceStringCCS = '${CCSProjectFolder}\';

% Construct the full CCS workspace path
ccsWorkspace = fullfile(mainSrcDir, 'CCS_Project');

% Preallocate updated include files, replacing the full path with the relative paths
includeFilesWithCCSProjectMacro= includeFiles;

% Loop through each path in the INCLUDEFILES
for i = 1:length(includeFiles)

    % Use the getRelativeFilePath function to calculate the relative path
    relativePath = am263x.getRelativeFilePath(ccsWorkspace, includeFiles{i});

    % Check if the relative path is different from the original include path
    if ~strcmp(includeFiles{i}, relativePath)
        % If different, append the CCSProjectFolder macro
        includeFilesWithCCSProjectMacro{i} = fullfile(replaceStringCCS, relativePath);
    else
        % If the same, keep the original include path
        includeFilesWithCCSProjectMacro{i} = includeFiles{i};
    end
end


% 'I' is needed before the includefiles as per the .projectspec syntax
% Add the '-I ' prefix to each file path (note the space after -I)
includeFilesWithPrefix = strcat('-I ', includeFilesWithCCSProjectMacro);
% Join all the file paths into a single string separated by spaces
% (projectspec format requirement for include files )
includeFilesString = strjoin(includeFilesWithPrefix, ' ');


%   'arm_cortex_m_multitasking.c' is not having the full path in the
%   listOfFiles , so need to search if this is present then  need  to
%   append the full path with it , ( projectspec requires the fullpath of
%   the files )
% File to search for
fileToSearch = 'arm_cortex_m_multitasking.c';
% Check if the file is present in the list
fileFound  = false;
for i = 1:length(listOfSourceFiles)
    if strcmp(listOfSourceFiles{i}, fileToSearch)
        fileFound  = true;
        break;
    end
end
% Append the path if the file is found
if fileFound
    new_file = fullfile(pwd, fileToSearch);
    listOfFilesWithFullPathAppend = [listOfSourceFiles(1:i-1), {new_file}, listOfSourceFiles(i+1:end)];
else
    listOfFilesWithFullPathAppend = listOfSourceFiles;
end


% Initialize a cell array to hold the updated file paths
listOfFilesWithRelativePath = cell(size(listOfFilesWithFullPathAppend));

% Define the CCS project folder path
ccsProjectFolderPath = 'CCSProjectFolder';

% Loop through each file path
for i = 1:length(listOfFilesWithFullPathAppend)
    filePath = listOfFilesWithFullPathAppend{i};

    % Construct the full path to the CCS_Project directory
    ccsProjectDir = fullfile(mainSrcDir, 'CCS_Project');

    % Check if the file path starts with the main source directory
    if startsWith(filePath, mainSrcDir)
        % Use the getRelativeFilePath function to calculate the relative path
        relativePath = am263x.getRelativeFilePath(ccsProjectDir, filePath);

        % use the relative path
        listOfFilesWithRelativePath{i} = relativePath;
    else
        % Keep the original path for files outside the main source directory
        listOfFilesWithRelativePath{i} = filePath;
    end
end


% constructing the configuration name
% Determine configuration based on processing unit and boot source
if strcmp(processingUnit, 'R5')
    % For CortexM4, use 'CM'
    % coreName = 'Cortex R.AM261x';

    if contains(compiler_flags, '-mlittle-endian')
        endianness = 'little';
        compiler_flags = strrep(compiler_flags, '-mlittle-endian', '');
    elseif contains(compiler_flags, '-mbig-endian')
        endianness = 'big';
    end
    % Remove '-ml  -c' from the compiler flags :for arm core
    compiler_flags = strrep(compiler_flags, '-c', '');
    compiler_flags = strrep(compiler_flags, '-ml', '');

    % Replace SDK library search-path macros with ${MCUSDKINSTALLDIR}-based
    % paths. The build system's make variables ($(TI_NORTOS) etc.) may resolve
    % to a wrong or outdated SDK in the CCS environment; explicit paths via the
    % project-scoped MCUSDKINSTALLDIR variable ensure the correct AM261X SDK
    % libraries are always found.
    linker_flags = strrep(linker_flags, '$(TI_NORTOS)',  ['${' tokenName '}/source/kernel/nortos/lib']);
    linker_flags = strrep(linker_flags, '$(TI_DRIVERS)', ['${' tokenName '}/source/drivers/lib']);
    linker_flags = strrep(linker_flags, '$(TI_BOARD)',   ['${' tokenName '}/source/board/lib']);
    linker_flags = strrep(linker_flags, '$(SFO_LIB)',    ['${' tokenName '}/source/calibration/lib']);
    linker_flags = strrep(linker_flags, '$(TI_LIB)',     '${CG_TOOL_ROOT}/lib');
    % Replace the build-system's LINKER_CMD_DIR placeholder with the actual
    % path to the project's linker command file. This file defines the R5F
    % memory map symbols (__BSS_END, __IRQ_STACK_END, etc.) required by the
    % NorTOS boot library.
    am263xPkgDir = fileparts(mfilename('fullpath'));
    linkerCmdPath = strrep(fullfile(am263xPkgDir, '..', 'toolchain', 'am261x', ...
        '+matlabshared', '+toolchain', '+ti_arm_clang', 'linker.cmd'), '\', '/');
    linker_flags = regexprep(linker_flags, '-Wl,-l\$\([^)]+\)/[^\s]*\.cmd', ...
        ['-Wl,-l' linkerCmdPath]);
end
% Construct the final configuration name
configurationName = 'debug';


% projectSPec requires compiler flags and linker flags  as a string
% Convert cell array to string array
compiler_defines = string(compiler_defines);
% Join all the entries into a single string separated by spaces
compiler_defines_string = strjoin(compiler_defines, ' ');
% Convert cell array to string array
linker_defines = string(linker_defines);
% Join all the entries into a single string separated by spaces
linker_defines_string = strjoin(linker_defines, ' ');


% Compiler_flags modification as required by .projectspec
%replace the 'i' in compiler flags with 'I' : required by .projectSPec
compiler_flags = strrep(compiler_flags, '-i$', '-I$');

flagsArray = strsplit(compiler_flags, ' ');
compiler_flags = strjoin(flagsArray, ' ');


% Create the .projectspec file
am263x.printProjectSpec(products, endianness, CGTInstallationDirectory, ccsProjectFolderPath, tokenName, TIDriverPath ,processingUnit, mainSrcDir, projectName, cgtVersion, outputFormat, linker_flags, configFile, LibrariesWithMacro, projectSpecfileName, cgtPath, deviceID, includeFilesString, configurationName, compiler_defines_string, linker_defines_string, compiler_flags, listOfFilesWithRelativePath);

end