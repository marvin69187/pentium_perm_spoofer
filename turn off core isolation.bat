@echo off
title Turn Off Core Isolation - Windows 11 Fix
color 0F

echo Checking if running as administrator...
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if '%errorlevel%' NEQ '0' (
    echo Requesting administrative privileges...
    goto UACPrompt
) else ( 
    goto gotAdmin 
)

:UACPrompt
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    echo UAC.ShellExecute "cmd.exe", "/c ""%~s0""", "", "runas", 1 >> "%temp%\getadmin.vbs"
    "%temp%\getadmin.vbs"
    del "%temp%\getadmin.vbs"
    exit /B

:gotAdmin
    pushd "%CD%"
    cd /d "%~dp0"

echo.
echo Disabling Core Isolation...
echo.

echo [1/4] Disabling Memory Integrity...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "Enabled" /t REG_DWORD /d 0 /f >nul 2>&1
if %errorlevel%==0 (
    color 0A
    echo ✓ Memory Integrity disabled
    timeout /t 1 >nul
    color 0F
) else (
    color 0C
    echo ✗ Failed to disable Memory Integrity
    timeout /t 1 >nul
    color 0F
)

echo.
echo [2/4] Disabling VBS (Virtualization Based Security)...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard" /v "EnableVirtualizationBasedSecurity" /t REG_DWORD /d 0 /f >nul 2>&1
if %errorlevel%==0 (
    color 0A
    echo ✓ VBS disabled
    timeout /t 1 >nul
    color 0F
) else (
    color 0C
    echo ✗ Failed to disable VBS
    timeout /t 1 >nul
    color 0F
)

echo.
echo [3/4] Disabling HVCI (Hypervisor-protected Code Integrity)...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "WasEnabledBy" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "Locked" /t REG_DWORD /d 0 /f >nul 2>&1
if %errorlevel%==0 (
    color 0A
    echo ✓ HVCI disabled
    timeout /t 1 >nul
    color 0F
) else (
    color 0C
    echo ✗ Failed to disable HVCI
    timeout /t 1 >nul
    color 0F
)

echo.
echo [4/4] Disabling Windows Defender Application Guard...
reg add "HKLM\SOFTWARE\Microsoft\Windows Defender\Application Guard" /v "AllowWindowsDefenderApplicationGuard" /t REG_DWORD /d 0 /f >nul 2>&1
if %errorlevel%==0 (
    color 0A
    echo ✓ Windows Defender Application Guard disabled
    timeout /t 1 >nul
    color 0F
) else (
    color 0C
    echo ✗ Failed to disable Windows Defender Application Guard
    timeout /t 1 >nul
    color 0F
)

echo.
echo Checking current Core Isolation status...
reg query "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "Enabled" >nul 2>&1
if %errorlevel%==0 (
    for /f "tokens=3" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity" /v "Enabled" 2^>nul ^| findstr "Enabled"') do (
        if "%%a"=="0x0" (
            color 0A
            echo ✓ Core Isolation is DISABLED
            timeout /t 2 >nul
            color 0F
        ) else (
            color 0E
            echo ! Core Isolation is ENABLED - Restart required
            timeout /t 2 >nul
            color 0F
        )
    )
) else (
    color 0F
    echo - Core Isolation status unknown
    timeout /t 1 >nul
    color 0F
)

echo.
echo ========================================
echo Core Isolation has been disabled!
echo.
echo IMPORTANT: You need to restart your PC
echo for the changes to take effect.
echo.
echo After restart, Core Isolation will be
echo completely turned off.
echo ========================================
echo.
echo Press any key to exit...
pause>nul
