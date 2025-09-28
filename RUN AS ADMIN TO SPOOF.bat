@echo off
setlocal
title Pentium Perm Woofer
echo made by marvin69
echo.

CD /D "%~dp0"
if not exist "UTIL\" (
    echo extract the folder, it MUST NOT be run without extracting.
    pause
    exit /b
)

endlocal


>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"

if '%errorlevel%' NEQ '0' (
    echo Requesting administrative privileges...
    goto UACPrompt
) else ( goto gotAdmin )

:UACPrompt
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    echo UAC.ShellExecute "cmd.exe", "/c ""%~s0""", "", "runas", 1 >> "%temp%\getadmin.vbs"
    "%temp%\getadmin.vbs"
    del "%temp%\getadmin.vbs"
    exit /B

:gotAdmin
    pushd "%CD%"
    cd /d "%~dp0"

cd /d "UTIL"

if not exist "Pentium.EXE" (
    echo your antivirus deleted the files, disable it then re-extract.
    pause
    exit /b
)


setlocal enabledelayedexpansion


    echo randomizing.
    call :SelectManufacturer
    echo Selected Manufacturer: !MANUFACTURER!
    echo.
    echo spoofing system...
    Pentium /SM "!MANUFACTURER!"
    call :RandomString 12
    Pentium /SS "%RANDOMSTR%"
    call :RealisticProductName
    Pentium /SP "%REALISTIC_PRODUCT%"
    call :RealisticVersion
    Pentium /SV "%REALISTIC_VERSION%"
    Pentium /SU auto
    call :RealisticWindowsEdition
    Pentium /SK "%REALISTIC_WINDOWS%"
    call :RealisticSystemFamily
    Pentium /SF "%REALISTIC_FAMILY%"
    
    echo spoofing mobo...
    Pentium /BM "!MANUFACTURER!"
    call :RandomString 14
    Pentium /BS "%RANDOMSTR%"
    call :RealisticMotherboardName
    Pentium /BP "%REALISTIC_MOTHERBOARD%"
    call :RealisticVersion
    Pentium /BV "%REALISTIC_VERSION%"
    call :RealisticAssetTag
    Pentium /BT "%REALISTIC_ASSET%"
    call :RealisticLocation
    Pentium /BLC "%REALISTIC_LOCATION%"
    
    echo spoofing bios...
    Pentium /IVN "!MANUFACTURER!"
    call :RealisticBIOSVersion
    Pentium /IV "%REALISTIC_BIOS%"
    call :RealisticInstallationDate
    Pentium /ID "%REALISTIC_DATE%"
    
    echo spoofing cpu...
    call :RandomString 12
    Pentium /PSN "%RANDOMSTR%"
    call :RealisticAssetTag
    Pentium /PAT "%REALISTIC_ASSET%"
    call :RealisticProcessorPart
    Pentium /PPN "%REALISTIC_PROCESSOR%"
    
    echo spoofing chassis...
    Pentium /CM "!MANUFACTURER!"
    call :RealisticChassisType
    Pentium /CT %REALISTIC_CHASSIS%
    call :RealisticVersion
    Pentium /CV "%REALISTIC_VERSION%"
    call :RandomString 12
    Pentium /CS "%RANDOMSTR%"
    call :RealisticAssetTag
    Pentium /CA "%REALISTIC_ASSET%"
    
    echo.
    echo.
    echo Do you want to spoof MAC address? (y/n)
    set /p choice=
    if /i "%choice%"=="y" (
        echo Spoofing MAC Address...
        
        FOR /F "tokens=1" %%a IN ('wmic nic where physicaladapter^=true get deviceid ^| findstr [0-9]') DO (
            CALL :MAC
            FOR %%b IN (0 00 000) DO (
                REG QUERY HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Class\{4D36E972-E325-11CE-BFC1-08002bE10318}\%%b%%a >NUL 2>NUL && REG ADD HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Class\{4D36E972-E325-11CE-BFC1-08002bE10318}\%%b%%a /v NetworkAddress /t REG_SZ /d !MAC!  /f >NUL 2>NUL
            )
        )

        FOR /F "tokens=1" %%a IN ('wmic nic where physicaladapter^=true get deviceid ^| findstr [0-9]') DO (
            FOR %%b IN (0 00 000) DO (
                REG QUERY HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Class\{4D36E972-E325-11CE-BFC1-08002bE10318}\%%b%%a >NUL 2>NUL && REG ADD HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Class\{4D36E972-E325-11CE-BFC1-08002bE10318}\%%b%%a /v PnPCapabilities /t REG_DWORD /d 24 /f >NUL 2>NUL
            )
        )

        FOR /F "tokens=2 delims=, skip=2" %%a IN ('"wmic nic where (netconnectionid like '%%') get netconnectionid,netconnectionstatus /format:csv"') DO (
            netsh interface set interface name="%%a" disable >NUL 2>NUL
            netsh interface set interface name="%%a" enable >NUL 2>NUL
        )
        
        echo MAC address spoofed successfully!
    ) else (
        echo Skipping MAC address spoofing...
    )
    
    timeout /T 3 >nul
    echo.
    echo.
    echo.
    echo.
    echo.
    echo.
    echo done restart pc
    echo made by marvin69
    echo discord.gg/H8XcCHvYf6
    echo press any key to exit!
    pause>nul

:SelectManufacturer
SET /A RND=%random%%%10
IF %RND%==0 SET MANUFACTURER=ASUSTeK Computer Inc.
IF %RND%==1 SET MANUFACTURER=MSI
IF %RND%==2 SET MANUFACTURER=Gigabyte Technology Co., Ltd.
IF %RND%==3 SET MANUFACTURER=ASRock Inc.
IF %RND%==4 SET MANUFACTURER=EVGA Corporation
IF %RND%==5 SET MANUFACTURER=ASUS Republic of Gamers
IF %RND%==6 SET MANUFACTURER=MSI Gaming
IF %RND%==7 SET MANUFACTURER=Gigabyte AORUS
IF %RND%==8 SET MANUFACTURER=ASRock Phantom Gaming
IF %RND%==9 SET MANUFACTURER=EVGA Gaming
GOTO :EOF

:RealisticProductName
SET /A RND=%random%%%8
IF %RND%==0 SET REALISTIC_PRODUCT=ROG Strix G15
IF %RND%==1 SET REALISTIC_PRODUCT=MSI Gaming X
IF %RND%==2 SET REALISTIC_PRODUCT=AORUS Xtreme
IF %RND%==3 SET REALISTIC_PRODUCT=Phantom Gaming
IF %RND%==4 SET REALISTIC_PRODUCT=EVGA FTW3
IF %RND%==5 SET REALISTIC_PRODUCT=ROG Crosshair
IF %RND%==6 SET REALISTIC_PRODUCT=MSI MPG
IF %RND%==7 SET REALISTIC_PRODUCT=AORUS Master
GOTO :EOF

:RealisticVersion
SET /A RND=%random%%%8
IF %RND%==0 SET REALISTIC_VERSION=1.0
IF %RND%==1 SET REALISTIC_VERSION=Rev 1.0
IF %RND%==2 SET REALISTIC_VERSION=A01
IF %RND%==3 SET REALISTIC_VERSION=Rev A
IF %RND%==4 SET REALISTIC_VERSION=1.1
IF %RND%==5 SET REALISTIC_VERSION=Rev 2.0
IF %RND%==6 SET REALISTIC_VERSION=B02
IF %RND%==7 SET REALISTIC_VERSION=Rev B
GOTO :EOF

:RealisticMotherboardName
SET /A RND=%random%%%6
IF %RND%==0 SET REALISTIC_MOTHERBOARD=H110M-A
IF %RND%==1 SET REALISTIC_MOTHERBOARD=B450M Pro4
IF %RND%==2 SET REALISTIC_MOTHERBOARD=Z390-A
IF %RND%==3 SET REALISTIC_MOTHERBOARD=B550M DS3H
IF %RND%==4 SET REALISTIC_MOTHERBOARD=X570-A PRO
IF %RND%==5 SET REALISTIC_MOTHERBOARD=H410M-A PRO
GOTO :EOF

:RealisticBIOSVersion
SET /A RND=%random%%%6
IF %RND%==0 SET REALISTIC_BIOS=P1.40
IF %RND%==1 SET REALISTIC_BIOS=F2
IF %RND%==2 SET REALISTIC_BIOS=A12
IF %RND%==3 SET REALISTIC_BIOS=1.0.0
IF %RND%==4 SET REALISTIC_BIOS=P2.10
IF %RND%==5 SET REALISTIC_BIOS=F3
GOTO :EOF

:RealisticProcessorPart
SET /A RND=%random%%%6
IF %RND%==0 SET REALISTIC_PROCESSOR=BX80684I78700K
IF %RND%==1 SET REALISTIC_PROCESSOR=100-000000926
IF %RND%==2 SET REALISTIC_PROCESSOR=BX80684I59600K
IF %RND%==3 SET REALISTIC_PROCESSOR=100-000000385
IF %RND%==4 SET REALISTIC_PROCESSOR=BX80684I79700K
IF %RND%==5 SET REALISTIC_PROCESSOR=100-000000386
GOTO :EOF

:RealisticChassisType
SET /A RND=%random%%%6
IF %RND%==0 SET REALISTIC_CHASSIS=1
IF %RND%==1 SET REALISTIC_CHASSIS=2
IF %RND%==2 SET REALISTIC_CHASSIS=3
IF %RND%==3 SET REALISTIC_CHASSIS=4
IF %RND%==4 SET REALISTIC_CHASSIS=5
IF %RND%==5 SET REALISTIC_CHASSIS=6
GOTO :EOF

:RealisticSystemFamily
SET /A RND=%random%%%15
IF %RND%==0 SET REALISTIC_FAMILY=ROG Strix
IF %RND%==1 SET REALISTIC_FAMILY=MSI Gaming
IF %RND%==2 SET REALISTIC_FAMILY=AORUS
IF %RND%==3 SET REALISTIC_FAMILY=Phantom Gaming
IF %RND%==4 SET REALISTIC_FAMILY=EVGA Gaming
IF %RND%==5 SET REALISTIC_FAMILY=ROG Crosshair
IF %RND%==6 SET REALISTIC_FAMILY=MSI MPG
IF %RND%==7 SET REALISTIC_FAMILY=AORUS Master
IF %RND%==8 SET REALISTIC_FAMILY=Phantom Gaming
IF %RND%==9 SET REALISTIC_FAMILY=EVGA FTW
IF %RND%==10 SET REALISTIC_FAMILY=ROG Maximus
IF %RND%==11 SET REALISTIC_FAMILY=MSI MEG
IF %RND%==12 SET REALISTIC_FAMILY=AORUS Elite
IF %RND%==13 SET REALISTIC_FAMILY=Phantom Gaming
IF %RND%==14 SET REALISTIC_FAMILY=EVGA SC
GOTO :EOF

:RealisticAssetTag
SET /A RND=%random%%%5
IF %RND%==0 SET REALISTIC_ASSET=Gaming-AT-001
IF %RND%==1 SET REALISTIC_ASSET=ROG-AT-123
IF %RND%==2 SET REALISTIC_ASSET=MSI-AT-456
IF %RND%==3 SET REALISTIC_ASSET=AORUS-AT-789
IF %RND%==4 SET REALISTIC_ASSET=EVGA-AT-012
GOTO :EOF

:RealisticLocation
SET /A RND=%random%%%4
IF %RND%==0 SET REALISTIC_LOCATION=Bottom
IF %RND%==1 SET REALISTIC_LOCATION=Top
IF %RND%==2 SET REALISTIC_LOCATION=Left
IF %RND%==3 SET REALISTIC_LOCATION=Right
GOTO :EOF

:RealisticWindowsEdition
SET /A RND=%random%%%4
IF %RND%==0 SET REALISTIC_WINDOWS=Windows 11 Pro
IF %RND%==1 SET REALISTIC_WINDOWS=Windows 11 Home
IF %RND%==2 SET REALISTIC_WINDOWS=Windows 10 Pro
IF %RND%==3 SET REALISTIC_WINDOWS=Windows 10 Home
GOTO :EOF

:RealisticInstallationDate
SET /A RND=%random%%%6
IF %RND%==0 SET REALISTIC_DATE=01/15/2024
IF %RND%==1 SET REALISTIC_DATE=02/20/2024
IF %RND%==2 SET REALISTIC_DATE=03/10/2024
IF %RND%==3 SET REALISTIC_DATE=04/05/2024
IF %RND%==4 SET REALISTIC_DATE=05/18/2024
IF %RND%==5 SET REALISTIC_DATE=06/22/2024
GOTO :EOF

:RandomString
SET COUNT=0
SET GEN=ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789
SET RANDOMSTR=
:RANDOMLOOP
SET /a COUNT+=1
SET RND=%random%
SET /A RND=RND%%36
SET RNDGEN=!GEN:~%RND%,1!
SET RANDOMSTR=!RANDOMSTR!!RNDGEN!
IF !COUNT!  LEQ %1 GOTO RANDOMLOOP
GOTO :EOF

:MAC
SET COUNT=0
SET GEN=ABCDEF0123456789
SET GEN2=26AE
SET MAC=
:MACLOOP
SET /a COUNT+=1
SET RND=%random%
SET /A RND=RND%%16
SET RNDGEN=!GEN:~%RND%,1!
SET /A RND2=RND%%4
SET RNDGEN2=!GEN2:~%RND2%,1!
IF "!COUNT!"  EQU "2" (SET MAC=!MAC!!RNDGEN2!) ELSE (SET MAC=!MAC!!RNDGEN!)
IF !COUNT!  LEQ 11 GOTO MACLOOP
GOTO :EOF

endlocal
pause>nul