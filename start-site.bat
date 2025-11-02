@echo off
title Paula Lopes - Iniciar Site
color 0A

echo.
echo ========================================
echo    PAULA LOPES - COACHING EDUCATIVO
echo    Iniciando Site
echo ========================================
echo.

echo Verificando se o servidor esta a correr...
echo.

REM Verificar se XAMPP esta instalado e a correr
if exist "C:\xampp\php\php.exe" (
    echo ✅ XAMPP encontrado!
    echo.
    echo Iniciando servidor PHP...
    echo URL: http://localhost:8000
    echo Para parar: Ctrl+C
    echo.
    echo Abrindo site no browser...
    start http://localhost:8000
    echo.
    echo Iniciando servidor...
    C:\xampp\php\php.exe -S localhost:8000
) else (
    echo ❌ XAMPP nao encontrado!
    echo.
    echo Para instalar XAMPP:
    echo 1. Download: https://www.apachefriends.org/download.html
    echo 2. Instalar e executar
    echo 3. Executar este script novamente
    echo.
    echo Abrindo guia de instalacao...
    start quick-start.html
)

echo.
echo Pressione qualquer tecla para sair...
pause >nul
