function makeInfo = rtwmakecfg
%RTWMAKECFG adds include and source directories to code generation make files.

% Specify include directories
srcDir = fullfile(fileparts(mfilename('fullpath')),'src');
includeDir = fullfile(fileparts(mfilename('fullpath')),'include');

% Also include the HWI block include path since the IPC_HWI block uses MW_hwi.h
blockHWIPath = fullfile(fileparts(fileparts(mfilename('fullpath'))), 'block_HWI');
hwiIncludeDir = fullfile(blockHWIPath, 'include');
hwiSrcDir = fullfile(blockHWIPath, 'src');

makeInfo.includePath = {includeDir, hwiIncludeDir};

% Specify source files
makeInfo.sourcePath = {srcDir, hwiSrcDir};
makeInfo.sources = {};

% Add MW_hwi.c to sources to ensure it's compiled
if exist(fullfile(hwiSrcDir, 'MW_hwi.c'), 'file')
    makeInfo.sources{end+1} = 'MW_hwi.c';
end
