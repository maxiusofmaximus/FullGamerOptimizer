@echo off
title Optimizador Full Gamer - Windows 11
echo ==============================
echo   Optimizando Windows 11 para Gaming
echo ==============================

:: Telemetría
sc stop DiagTrack >nul 2>&1
sc config DiagTrack start=disabled >nul 2>&1
sc stop dmwappushservice >nul 2>&1
sc config dmwappushservice start=disabled >nul 2>&1

:: Cortana
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f

:: OneDrive
taskkill /f /im OneDrive.exe >nul 2>&1
%SystemRoot%\SysWOW64\OneDriveSetup.exe /uninstall
%SystemRoot%\System32\OneDriveSetup.exe /uninstall

:: Apps basura
powershell.exe -Command "Get-AppxPackage *bing* | Remove-AppxPackage"
powershell.exe -Command "Get-AppxPackage *solitaire* | Remove-AppxPackage"
powershell.exe -Command "Get-AppxPackage *xbox* | Remove-AppxPackage"

:: Red gamer
netsh int tcp set global autotuninglevel=disabled
netsh int tcp set global rss=enabled
netsh int tcp set global ecncapability=disabled

:: Energía gamer
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
powercfg -setactive scheme_min

echo OPTIMIZACION COMPLETA
pause
