@echo off
title Paula Lopes - Servidor Local
color 0A

echo.
echo  ██████╗  █████╗ ██╗   ██╗██╗      █████╗     ██╗      ██████╗ ██████╗ ██████╗ ███████╗
echo  ██╔══██╗██╔══██╗██║   ██║██║     ██╔══██╗    ██║     ██╔═══██╗██╔══██╗██╔══██╗██╔════╝
echo  ██████╔╝███████║██║   ██║██║     ███████║    ██║     ██║   ██║██████╔╝██║  ██║█████╗  
echo  ██╔═══╝ ██╔══██║██║   ██║██║     ██╔══██║    ██║     ██║   ██║██╔═══╝ ██║  ██║██╔══╝  
echo  ██║     ██║  ██║╚██████╔╝███████╗██║  ██║    ███████╗╚██████╔╝██║     ██████╔╝███████╗
echo  ╚═╝     ╚═╝  ╚═╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝    ╚══════╝ ╚═════╝ ╚═╝     ╚═════╝ ╚══════╝
echo.
echo                    ███████╗██╗████████╗███████╗
echo                    ██╔════╝██║╚══██╔══╝██╔════╝
echo                    ███████╗██║   ██║   █████╗  
echo                    ╚════██║██║   ██║   ██╔══╝  
echo                    ███████║██║   ██║   ███████╗
echo                    ╚══════╝╚═╝   ╚═╝   ╚══════╝
echo.
echo ========================================
echo    COACHING EDUCATIVO - BLOG E NEWSLETTER
echo ========================================
echo.

:menu
echo.
echo [1] Verificar se XAMPP esta instalado
echo [2] Verificar se WAMP esta instalado  
echo [3] Tentar iniciar servidor PHP
echo [4] Abrir guia de instalacao
echo [5] Abrir site (se disponivel)
echo [6] Sair
echo.
set /p choice="Escolha uma opcao (1-6): "

if "%choice%"=="1" goto check_xampp
if "%choice%"=="2" goto check_wamp
if "%choice%"=="3" goto start_php
if "%choice%"=="4" goto open_guide
if "%choice%"=="5" goto open_site
if "%choice%"=="6" goto exit
goto menu

:check_xampp
echo.
echo Verificando XAMPP...
if exist "C:\xampp\php\php.exe" (
    echo ✅ XAMPP encontrado em C:\xampp\
    echo.
    echo Para usar o XAMPP:
    echo 1. Abrir XAMPP Control Panel
    echo 2. Iniciar Apache e MySQL
    echo 3. Copiar ficheiros para C:\xampp\htdocs\SITE\
    echo 4. Acessar http://localhost/SITE/
    echo.
    echo Deseja abrir o XAMPP Control Panel? (s/n)
    set /p open="> "
    if /i "%open%"=="s" start "C:\xampp\xampp-control.exe"
) else (
    echo ❌ XAMPP nao encontrado!
    echo.
    echo Para instalar XAMPP:
    echo 1. Download: https://www.apachefriends.org/download.html
    echo 2. Instalar e executar
    echo 3. Executar este script novamente
)
goto menu

:check_wamp
echo.
echo Verificando WAMP...
if exist "C:\wamp64\bin\php\php8.2.12\php.exe" (
    echo ✅ WAMP encontrado em C:\wamp64\
    echo.
    echo Para usar o WAMP:
    echo 1. Abrir WAMP Server
    echo 2. Copiar ficheiros para C:\wamp64\www\SITE\
    echo 3. Acessar http://localhost/SITE/
    echo.
    echo Deseja abrir o WAMP Server? (s/n)
    set /p open="> "
    if /i "%open%"=="s" start "C:\wamp64\wampmanager.exe"
) else (
    echo ❌ WAMP nao encontrado!
    echo.
    echo Para instalar WAMP:
    echo 1. Download: https://www.wampserver.com/
    echo 2. Instalar e executar
    echo 3. Executar este script novamente
)
goto menu

:start_php
echo.
echo Tentando iniciar servidor PHP...
echo.

REM Tentar XAMPP
if exist "C:\xampp\php\php.exe" (
    echo ✅ Iniciando com XAMPP...
    echo URL: http://localhost:8000
    echo Para parar: Ctrl+C
    echo.
    C:\xampp\php\php.exe -S localhost:8000
    goto menu
)

REM Tentar WAMP
if exist "C:\wamp64\bin\php\php8.2.12\php.exe" (
    echo ✅ Iniciando com WAMP...
    echo URL: http://localhost:8000
    echo Para parar: Ctrl+C
    echo.
    C:\wamp64\bin\php\php8.2.12\php.exe -S localhost:8000
    goto menu
)

REM Tentar PHP no PATH
php -S localhost:8000 2>nul
if %errorlevel%==0 (
    echo ✅ Servidor iniciado com sucesso!
    echo URL: http://localhost:8000
    echo Para parar: Ctrl+C
    goto menu
)

echo ❌ PHP nao encontrado!
echo.
echo Instale XAMPP ou WAMP para continuar.
goto menu

:open_guide
echo.
echo Abrindo guia de instalacao...
start quick-start.html
goto menu

:open_site
echo.
echo Tentando abrir o site...
start http://localhost:8000/index.html
start http://localhost/SITE/index.html
goto menu

:exit
echo.
echo Obrigado por usar o sistema Paula Lopes!
echo.
pause
exit
