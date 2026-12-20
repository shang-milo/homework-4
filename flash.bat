@echo off
title Flash - can_button_rx

set "PROG=C:\Users\milo\AppData\Local\stm32cube\bundles\programmer\2.24.0+st.1\bin\STM32_Programmer_CLI.exe"
set "ELF=%~dp0build\Debug\can_button_rx.elf"

echo ============================================
echo   Flash: can_button_rx
echo ============================================
echo.

if not exist "%PROG%" (
    echo [ERROR] Programmer not found:
    echo   %PROG%
    goto :end
)

if not exist "%ELF%" (
    echo [ERROR] Firmware not found:
    echo   %ELF%
    echo Please Build the project in VS Code first.
    goto :end
)

echo Firmware: %ELF%
echo Flashing... Make sure ST-Link is plugged in and VS Code is NOT debugging.
echo.

"%PROG%" -c port=SWD -w "%ELF%" -rst

if %errorlevel% equ 0 (
    echo.
    echo [OK] Flash done! Chip has been reset.
) else (
    echo.
    echo [FAILED] Flash failed. Check in order:
    echo   1. ST-Link plugged in (try another USB port / no Hub)
    echo   2. VS Code is NOT debugging (stop debug before flash)
    echo   3. Close Keil / CubeIDE or other apps using ST-Link
    echo   4. SWD wiring (VCC / GND / SWDIO / SWCLK)
)

:end
echo.
pause
