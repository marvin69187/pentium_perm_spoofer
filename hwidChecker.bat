@echo off
title HWID Checker discord.gg/H8XcCHvYf6 this is shit but it works
color 0F

:start
cls

echo System Serial:
for /f "tokens=2 delims==" %%a in ('wmic path win32_computersystemproduct get identifyingnumber /value ^| findstr "IdentifyingNumber"') do echo %%a
echo.
echo System Product:
for /f "tokens=2 delims==" %%a in ('wmic computersystem get model /value ^| findstr "Model"') do echo %%a
echo.
echo System UUID:
for /f "tokens=2 delims==" %%a in ('wmic path win32_computersystemproduct get uuid /value ^| findstr "UUID"') do echo %%a
echo.

echo Baseboard Serial:
for /f "tokens=2 delims==" %%a in ('wmic baseboard get serialnumber /value ^| findstr "SerialNumber"') do echo %%a
echo.
echo Baseboard Product:
for /f "tokens=2 delims==" %%a in ('wmic baseboard get product /value ^| findstr "Product"') do echo %%a
echo.
echo Baseboard Version:
for /f "tokens=2 delims==" %%a in ('wmic baseboard get version /value ^| findstr "Version"') do echo %%a
echo.

echo BIOS Vendor:
for /f "tokens=2 delims==" %%a in ('wmic bios get manufacturer /value ^| findstr "Manufacturer"') do echo %%a
echo.
echo BIOS Version:
for /f "tokens=2 delims==" %%a in ('wmic bios get version /value ^| findstr "Version"') do echo %%a
echo.

echo Processor Serial:
for /f "tokens=2 delims==" %%a in ('wmic cpu get serialnumber /value ^| findstr "SerialNumber"') do echo %%a
echo.
echo Processor Asset Tag:
for /f "tokens=2 delims==" %%a in ('wmic cpu get assettag /value ^| findstr "AssetTag"') do echo %%a
echo.
echo Processor Part Number:
for /f "tokens=2 delims==" %%a in ('wmic cpu get partnumber /value ^| findstr "PartNumber"') do echo %%a
echo.

echo Chassis Manufacturer:
for /f "tokens=2 delims==" %%a in ('wmic path win32_systemenclosure get manufacturer /value ^| findstr "Manufacturer"') do echo %%a
echo.
echo Chassis Version:
for /f "tokens=2 delims==" %%a in ('wmic path win32_systemenclosure get version /value ^| findstr "Version"') do echo %%a
echo.
echo Chassis Serial:
for /f "tokens=2 delims==" %%a in ('wmic path win32_systemenclosure get serialnumber /value ^| findstr "SerialNumber"') do echo %%a
echo.

echo MAC Addresses:
getmac /v
echo.
echo Press any key to check again...
pause>nul
goto start