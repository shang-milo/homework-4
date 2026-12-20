@echo off
title Read CAN / RCC registers

set "PROG=C:\Users\milo\AppData\Local\stm32cube\bundles\programmer\2.24.0+st.1\bin\STM32_Programmer_CLI.exe"

echo ============================================
echo   Read CAN1 + RCC registers (HOTPLUG, no reset)
echo ============================================
echo.
echo IMPORTANT:
echo   1. ST-Link connected to target board
echo   2. Close VS Code debug session first
echo   3. Power-cycle the target board NOW, wait 2 seconds
echo      so the program is running when we read registers
echo.
pause

echo.
echo ===== CAN1_MCR  0x40006400 =====
"%PROG%" -c port=SWD mode=HOTPLUG freq=400 -r32 0x40006400 1
echo ===== CAN1_MSR  0x40006404 =====
"%PROG%" -c port=SWD mode=HOTPLUG freq=400 -r32 0x40006404 1
echo ===== CAN1_TSR  0x40006408 =====
"%PROG%" -c port=SWD mode=HOTPLUG freq=400 -r32 0x40006408 1
echo ===== CAN1_ESR  0x40006418 =====
"%PROG%" -c port=SWD mode=HOTPLUG freq=400 -r32 0x40006418 1
echo ===== CAN1_BTR  0x4000641C =====
"%PROG%" -c port=SWD mode=HOTPLUG freq=400 -r32 0x4000641C 1

echo.
echo ===== RCC_CR     0x40021000 =====
"%PROG%" -c port=SWD mode=HOTPLUG freq=400 -r32 0x40021000 1
echo ===== RCC_CFGR   0x40021004 =====
"%PROG%" -c port=SWD mode=HOTPLUG freq=400 -r32 0x40021004 1
echo ===== RCC_APB1ENR 0x4002101C =====
"%PROG%" -c port=SWD mode=HOTPLUG freq=400 -r32 0x4002101C 1

echo.
echo Done. Please screenshot this window.
pause
