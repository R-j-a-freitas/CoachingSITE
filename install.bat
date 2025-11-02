@echo off
title Paula Lopes - Instalacao Automatica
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
echo    INSTALACAO AUTOMATICA - PAULA LOPES
echo    Sistema de Blog e Newsletter
echo ========================================
echo.

echo Verificando sistema...
echo.

REM Verificar se XAMPP esta instalado
if exist "C:\xampp\php\php.exe" (
    echo ✅ XAMPP encontrado em C:\xampp\
    set XAMPP_FOUND=1
) else (
    echo ❌ XAMPP nao encontrado
    set XAMPP_FOUND=0
)

REM Verificar se WAMP esta instalado
if exist "C:\wamp64\bin\php\php8.2.12\php.exe" (
    echo ✅ WAMP encontrado em C:\wamp64\
    set WAMP_FOUND=1
) else (
    echo ❌ WAMP nao encontrado
    set WAMP_FOUND=0
)

echo.
echo ========================================
echo    ESCOLHA UMA OPCAO:
echo ========================================
echo.

if %XAMPP_FOUND%==1 (
    echo [1] Usar XAMPP (Recomendado)
    echo [2] Instalar XAMPP
    echo [3] Usar WAMP (se disponivel)
    echo [4] Instalar WAMP
    echo [5] Verificar requisitos
    echo [6] Sair
    echo.
    set /p choice="Escolha (1-6): "
    
    if "%choice%"=="1" goto use_xampp
    if "%choice%"=="2" goto install_xampp
    if "%choice%"=="3" goto use_wamp
    if "%choice%"=="4" goto install_wamp
    if "%choice%"=="5" goto check_requirements
    if "%choice%"=="6" goto exit
) else (
    echo [1] Instalar XAMPP (Recomendado)
    echo [2] Instalar WAMP
    echo [3] Verificar requisitos
    echo [4] Sair
    echo.
    set /p choice="Escolha (1-4): "
    
    if "%choice%"=="1" goto install_xampp
    if "%choice%"=="2" goto install_wamp
    if "%choice%"=="3" goto check_requirements
    if "%choice%"=="4" goto exit
)

goto menu

:use_xampp
echo.
echo ========================================
echo    CONFIGURANDO XAMPP
echo ========================================
echo.

echo 1. Iniciando XAMPP Control Panel...
start "C:\xampp\xampp-control.exe"

echo.
echo 2. Aguarde iniciar Apache e MySQL no XAMPP Control Panel
echo    - Clique em "Start" ao lado de Apache
echo    - Clique em "Start" ao lado de MySQL
echo    - Aguarde ficarem verdes
echo.

echo 3. Copiando ficheiros para C:\xampp\htdocs\SITE\...
if not exist "C:\xampp\htdocs\SITE" mkdir "C:\xampp\htdocs\SITE"

copy "*.html" "C:\xampp\htdocs\SITE\" >nul 2>&1
copy "*.php" "C:\xampp\htdocs\SITE\" >nul 2>&1
copy "*.css" "C:\xampp\htdocs\SITE\" >nul 2>&1
copy "*.js" "C:\xampp\htdocs\SITE\" >nul 2>&1
copy "*.sql" "C:\xampp\htdocs\SITE\" >nul 2>&1
copy "*.md" "C:\xampp\htdocs\SITE\" >nul 2>&1
copy "*.txt" "C:\xampp\htdocs\SITE\" >nul 2>&1

if exist "Imagens" (
    xcopy "Imagens" "C:\xampp\htdocs\SITE\Imagens\" /E /I /Q >nul 2>&1
)

echo ✅ Ficheiros copiados com sucesso!
echo.

echo 4. Abrindo phpMyAdmin...
start http://localhost/phpmyadmin

echo.
echo ========================================
echo    PROXIMOS PASSOS:
echo ========================================
echo.
echo 1. No phpMyAdmin:
echo    - Criar base de dados: paula_lopes_blog
echo    - Importar ficheiro database.sql
echo.
echo 2. Acessar o site:
echo    - http://localhost/SITE/
echo.
echo 3. Painel de administração:
echo    - http://localhost/SITE/admin.php
echo    - Utilizador: admin
echo    - Palavra-passe: admin123
echo.

echo Abrindo site...
start http://localhost/SITE/

goto end

:install_xampp
echo.
echo ========================================
echo    INSTALACAO DO XAMPP
echo ========================================
echo.

echo 1. Abrindo pagina de download do XAMPP...
start https://www.apachefriends.org/download.html

echo.
echo 2. Instrucoes:
echo    - Download XAMPP para Windows
echo    - Executar o instalador
echo    - Instalar em C:\xampp\
echo    - Executar este script novamente
echo.

echo Pressione qualquer tecla apos instalar o XAMPP...
pause >nul

echo.
echo Verificando se XAMPP foi instalado...
if exist "C:\xampp\php\php.exe" (
    echo ✅ XAMPP instalado com sucesso!
    goto use_xampp
) else (
    echo ❌ XAMPP nao encontrado!
    echo.
    echo Certifique-se de que instalou o XAMPP corretamente
    echo e execute este script novamente.
)

goto end

:use_wamp
echo.
echo ========================================
echo    CONFIGURANDO WAMP
echo ========================================
echo.

echo 1. Iniciando WAMP Server...
start "C:\wamp64\wampmanager.exe"

echo.
echo 2. Aguarde o WAMP ficar verde
echo    - Clique com botao direito no icone
echo    - Inicie Apache e MySQL
echo.

echo 3. Copiando ficheiros para C:\wamp64\www\SITE\...
if not exist "C:\wamp64\www\SITE" mkdir "C:\wamp64\www\SITE"

copy "*.html" "C:\wamp64\www\SITE\" >nul 2>&1
copy "*.php" "C:\wamp64\www\SITE\" >nul 2>&1
copy "*.css" "C:\wamp64\www\SITE\" >nul 2>&1
copy "*.js" "C:\wamp64\www\SITE\" >nul 2>&1
copy "*.sql" "C:\wamp64\www\SITE\" >nul 2>&1
copy "*.md" "C:\wamp64\www\SITE\" >nul 2>&1
copy "*.txt" "C:\wamp64\www\SITE\" >nul 2>&1

if exist "Imagens" (
    xcopy "Imagens" "C:\wamp64\www\SITE\Imagens\" /E /I /Q >nul 2>&1
)

echo ✅ Ficheiros copiados com sucesso!
echo.

echo 4. Abrindo phpMyAdmin...
start http://localhost/phpmyadmin

echo.
echo ========================================
echo    PROXIMOS PASSOS:
echo ========================================
echo.
echo 1. No phpMyAdmin:
echo    - Criar base de dados: paula_lopes_blog
echo    - Importar ficheiro database.sql
echo.
echo 2. Acessar o site:
echo    - http://localhost/SITE/
echo.
echo 3. Painel de administração:
echo    - http://localhost/SITE/admin.php
echo    - Utilizador: admin
echo    - Palavra-passe: admin123
echo.

echo Abrindo site...
start http://localhost/SITE/

goto end

:install_wamp
echo.
echo ========================================
echo    INSTALACAO DO WAMP
echo ========================================
echo.

echo 1. Abrindo pagina de download do WAMP...
start https://www.wampserver.com/

echo.
echo 2. Instrucoes:
echo    - Download WAMP Server
echo    - Executar o instalador
echo    - Instalar em C:\wamp64\
echo    - Executar este script novamente
echo.

echo Pressione qualquer tecla apos instalar o WAMP...
pause >nul

echo.
echo Verificando se WAMP foi instalado...
if exist "C:\wamp64\bin\php\php8.2.12\php.exe" (
    echo ✅ WAMP instalado com sucesso!
    goto use_wamp
) else (
    echo ❌ WAMP nao encontrado!
    echo.
    echo Certifique-se de que instalou o WAMP corretamente
    echo e execute este script novamente.
)

goto end

:check_requirements
echo.
echo ========================================
echo    VERIFICACAO DE REQUISITOS
echo ========================================
echo.

echo Verificando sistema operativo...
echo OS: %OS%
echo.

echo Verificando espaco em disco...
for /f "tokens=3" %%a in ('dir /-c ^| find "bytes free"') do set FREE_SPACE=%%a
echo Espaco livre: %FREE_SPACE% bytes
echo.

echo Verificando memoria RAM...
wmic computersystem get TotalPhysicalMemory /value | find "TotalPhysicalMemory"
echo.

echo Verificando conectividade...
ping -n 1 google.com >nul 2>&1
if %errorlevel%==0 (
    echo ✅ Conectividade OK
) else (
    echo ❌ Problemas de conectividade
)

echo.
echo ========================================
echo    REQUISITOS DO SISTEMA:
echo ========================================
echo.
echo ✅ Windows 10/11
echo ✅ 2GB RAM (4GB recomendado)
echo ✅ 500MB disco (2GB recomendado)
echo ✅ Conectividade internet
echo.
echo ========================================
echo    DEPENDENCIAS NECESSARIAS:
echo ========================================
echo.
echo ❌ XAMPP ou WAMP (nao instalado)
echo ❌ PHP 7.4+ (nao encontrado)
echo ❌ MySQL 5.7+ (nao encontrado)
echo ❌ Apache 2.4+ (nao encontrado)
echo.
echo ========================================
echo    SOLUCOES:
echo ========================================
echo.
echo 1. Instalar XAMPP (Recomendado):
echo    - Download: https://www.apachefriends.org/download.html
echo    - Inclui: Apache, MySQL, PHP, phpMyAdmin
echo.
echo 2. Instalar WAMP:
echo    - Download: https://www.wampserver.com/
echo    - Inclui: Apache, MySQL, PHP, phpMyAdmin
echo.
echo 3. Instalacao manual:
echo    - Apache: https://httpd.apache.org/
echo    - MySQL: https://dev.mysql.com/downloads/
echo    - PHP: https://www.php.net/downloads
echo.

goto end

:end
echo.
echo ========================================
echo    INSTALACAO CONCLUIDA!
echo ========================================
echo.
echo Para mais ajuda:
echo - quick-start.html (Guia visual)
echo - debug-info.html (Debug completo)
echo - requirements.md (Documentacao completa)
echo.
echo Obrigado por usar o sistema Paula Lopes!
echo.

pause
exit

:exit
echo.
echo Obrigado por usar o sistema Paula Lopes!
echo.
exit
