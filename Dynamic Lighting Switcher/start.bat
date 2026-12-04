@echo off
setlocal

set "KEY=HKCU\Software\Microsoft\Lighting"
set "VAL=AmbientLightingEnabled"
set "CUR=1"

for /f "tokens=3" %%A in ('reg query "%KEY%" /v "%VAL%" 2^>nul ^| findstr /i "%VAL%"') do (
    set /a "CUR=%%A" 2>nul
)

if "%CUR%"=="1" (
    reg add "%KEY%" /v "%VAL%" /t REG_DWORD /d 0 /f >nul
) else (
    reg add "%KEY%" /v "%VAL%" /t REG_DWORD /d 1 /f >nul
)
REM This is a script by soorzj. No harm to system or devices intended
endlocal
