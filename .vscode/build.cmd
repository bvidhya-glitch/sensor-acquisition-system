@echo off
setlocal

rem Load the compiler, Windows SDK headers, and libraries for this build only.
call "C:\Program Files\Microsoft Visual Studio\18\Community\Common7\Tools\VsDevCmd.bat" -arch=x64 -host_arch=x64 >nul
if errorlevel 1 exit /b %errorlevel%

rem Resolve the project relative to this script, regardless of the active editor.
pushd "%~dp0.."
if errorlevel 1 exit /b %errorlevel%

if not exist "build" mkdir "build"
if not exist "build" (
    popd
    exit /b 1
)

rem Build from inside build so linker and compiler outputs stay together.
cd "build"
cl.exe /Zi /nologo /Fe:main.exe /Fo:main.obj /Fd:compiler.pdb "..\main.c"
set "BUILD_RESULT=%errorlevel%"
popd
exit /b %BUILD_RESULT%
