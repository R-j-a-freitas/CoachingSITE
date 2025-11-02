@echo off
title Paula Lopes - PowerShell Server
color 0A

echo.
echo ========================================
echo    PAULA LOPES - POWERSHELL SERVER
echo ========================================
echo.

echo Executando script PowerShell...
echo.

REM Executar script PowerShell
powershell.exe -ExecutionPolicy Bypass -File "start-server-simple.ps1"

echo.
echo Script PowerShell concluido.
pause
