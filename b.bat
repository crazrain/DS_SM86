@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1
cd /d D:\study\ai\DS_SM86
cargo build --release -p ds-server 2>&1
if errorlevel 1 (echo BUILD_FAILED & exit /b 1)
copy /Y target\release\ds-server.exe target\release\ds-server-sm89.exe
echo WROTE
