@echo off
title Restaurador Windows 11
echo ==============================
echo Restaurando configuraciones...
echo ==============================

:: Telemetría
sc config DiagTrack start=auto >nul 2>&1
sc start DiagTrack >nul 2>&1
sc config dmwappushservice start=auto >nul 2>&1
sc start dmwappushservice >nul 2>&1

:: Cortana
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /f

:: OneDrive
%SystemRoot%\SysWOW64\OneDriveSetup.exe /install
%SystemRoot%\System32\OneDriveSetup.exe /install

:: Restaurar apps
powershell -Command "Get-AppxPackage -AllUsers | foreach {Add-AppxPackage -DisableDevelopmentMode -Register '$($_.InstallLocation)\AppXManifest.xml'}"

:: Energía equilibrada
powercfg -setactive SCHEME_BALANCED

echo RESTAURACION COMPLETA
pause
