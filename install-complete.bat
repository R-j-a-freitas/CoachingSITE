@echo off
title Paula Lopes - Instalação Completa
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
echo    INSTALACAO COMPLETA - PAULA LOPES
echo    Sistema de Blog e Newsletter
echo ========================================
echo.

echo Verificando requisitos...
echo.

REM Verificar se XAMPP esta instalado
if exist "C:\xampp\htdocs" (
    echo ✅ XAMPP encontrado
    set XAMPP_FOUND=1
) else (
    echo ❌ XAMPP nao encontrado
    set XAMPP_FOUND=0
)

REM Verificar se WAMP esta instalado
if exist "C:\wamp64\www" (
    echo ✅ WAMP encontrado
    set WAMP_FOUND=1
) else (
    echo ❌ WAMP nao encontrado
    set WAMP_FOUND=0
)

if %XAMPP_FOUND%==0 if %WAMP_FOUND%==0 (
    echo.
    echo ❌ Nenhum servidor encontrado!
    echo.
    echo Para instalar:
    echo - XAMPP: https://www.apachefriends.org/download.html
    echo - WAMP: https://www.wampserver.com/
    echo.
    echo Apos instalar, execute este script novamente.
    echo.
    goto exit
)

echo.
echo ========================================
echo    ESCOLHA A OPCAO DE INSTALACAO:
echo ========================================
echo.

echo [1] Instalacao Completa (Recomendado)
echo     - Deploy dos ficheiros
echo     - Configuracao da base de dados
echo     - Iniciar servidores
echo     - Abrir site
echo.
echo [2] Apenas Deploy dos Ficheiros
echo     - Copiar ficheiros para XAMPP/WAMP
echo.
echo [3] Apenas Configurar Base de Dados
echo     - Criar BD e importar estrutura
echo.
echo [4] Verificar Instalacao
echo     - Testar conexoes e funcionalidades
echo.
echo [5] Sair
echo.

set /p choice="Escolha (1-5): "

if "%choice%"=="1" goto complete_install
if "%choice%"=="2" goto deploy_only
if "%choice%"=="3" goto database_only
if "%choice%"=="4" goto verify_install
if "%choice%"=="5" goto exit

:complete_install
echo.
echo ========================================
echo    INSTALACAO COMPLETA
echo ========================================
echo.

echo 1. Executando deploy dos ficheiros...
call deploy-site.bat
if %errorlevel% neq 0 (
    echo ❌ Erro no deploy dos ficheiros
    goto exit
)

echo.
echo 2. Configurando base de dados...
call setup-database.bat
if %errorlevel% neq 0 (
    echo ❌ Erro na configuracao da base de dados
    goto exit
)

echo.
echo 3. Iniciando servidores...
echo.
echo IMPORTANTE: Inicie manualmente os servidores:
echo.
if %XAMPP_FOUND%==1 (
    echo - XAMPP: Abra XAMPP Control Panel e inicie Apache + MySQL
    start C:\xampp\xampp-control.exe
)
if %WAMP_FOUND%==1 (
    echo - WAMP: Abra WAMP Server e aguarde ficar verde
    start C:\wamp64\wampmanager.exe
)

echo.
echo 4. Aguardando servidores iniciarem...
echo Aguarde 10 segundos para os servidores iniciarem...
timeout /t 10 /nobreak >nul

echo.
echo 5. Abrindo site...
start http://localhost/SITE/
start http://localhost/SITE/admin.php

echo.
echo ✅ INSTALACAO COMPLETA CONCLUIDA!
echo.
echo URLs disponiveis:
echo - Site: http://localhost/SITE/
echo - Blog: http://localhost/SITE/blog.php
echo - Admin: http://localhost/SITE/admin.php
echo - phpMyAdmin: http://localhost/phpmyadmin
echo.
echo Credenciais de admin:
echo - Utilizador: admin
echo - Palavra-passe: admin123
echo.

goto end

:deploy_only
echo.
echo ========================================
echo    DEPLOY DOS FICHEIROS
echo ========================================
echo.

call deploy-site.bat

goto end

:database_only
echo.
echo ========================================
echo    CONFIGURACAO DA BASE DE DADOS
echo ========================================
echo.

call setup-database.bat

goto end

:verify_install
echo.
echo ========================================
echo    VERIFICACAO DA INSTALACAO
echo ========================================
echo.

echo 1. Verificando ficheiros...
if exist "C:\xampp\htdocs\SITE\index.html" (
    echo ✅ Site XAMPP: OK
) else if exist "C:\wamp64\www\SITE\index.html" (
    echo ✅ Site WAMP: OK
) else (
    echo ❌ Ficheiros do site nao encontrados
)

echo.
echo 2. Verificando base de dados...
if exist "C:\xampp\mysql\bin\mysql.exe" (
    C:\xampp\mysql\bin\mysql.exe -u root -e "USE paula_lopes_blog; SHOW TABLES;" 2>nul
    if %errorlevel%==0 (
        echo ✅ Base de dados XAMPP: OK
    ) else (
        echo ❌ Base de dados XAMPP: Erro
    )
) else if exist "C:\wamp64\bin\mysql\mysql8.2.12\bin\mysql.exe" (
    C:\wamp64\bin\mysql\mysql8.2.12\bin\mysql.exe -u root -e "USE paula_lopes_blog; SHOW TABLES;" 2>nul
    if %errorlevel%==0 (
        echo ✅ Base de dados WAMP: OK
    ) else (
        echo ❌ Base de dados WAMP: Erro
    )
) else (
    echo ❌ MySQL nao encontrado
)

echo.
echo 3. Testando URLs...
echo.
echo Deseja testar as URLs? (s/n)
set /p test_urls="> "
if /i "%test_urls%"=="s" (
    echo Abrindo URLs de teste...
    start http://localhost/SITE/
    start http://localhost/SITE/blog.php
    start http://localhost/SITE/admin.php
    start http://localhost/phpmyadmin
)

goto end

:exit
echo.
echo Instalacao cancelada.
echo.

:end
echo.
echo ========================================
echo    INSTALACAO CONCLUIDA!
echo ========================================
echo.
echo Obrigado por usar o sistema Paula Lopes!
echo.
echo Para mais ajuda:
echo - quick-start.html (Guia visual)
echo - requirements.md (Documentacao completa)
echo - debug-info.html (Debug completo)
echo.
pause
exit
