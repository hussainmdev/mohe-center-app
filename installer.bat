@echo off
cd /d "%~dp0"

set "ISCC=%ProgramFiles%\Inno Setup 7\ISCC.exe"
if not exist "%ISCC%" set "ISCC=%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe"
if not exist "%ISCC%" (
  echo Inno Setup was not found. Install it from https://jrsoftware.org/isinfo.php
  exit /b 1
)

call "%~dp0build.bat"
if errorlevel 1 exit /b 1

"%ISCC%" mohe_center_script.iss
