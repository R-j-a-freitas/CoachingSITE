@echo off
title Paula Lopes - Deploy do Site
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
echo    DEPLOY AUTOMATICO - PAULA LOPES
echo    Sistema de Blog e Newsletter
echo ========================================
echo.

echo Verificando ambiente...
echo.

REM Verificar se XAMPP esta instalado
if exist "C:\xampp\htdocs" (
    echo ✅ XAMPP encontrado em C:\xampp\
    set XAMPP_FOUND=1
    set XAMPP_PATH=C:\xampp\htdocs
) else (
    echo ❌ XAMPP nao encontrado
    set XAMPP_FOUND=0
)

REM Verificar se WAMP esta instalado
if exist "C:\wamp64\www" (
    echo ✅ WAMP encontrado em C:\wamp64\
    set WAMP_FOUND=1
    set WAMP_PATH=C:\wamp64\www
) else (
    echo ❌ WAMP nao encontrado
    set WAMP_FOUND=0
)

echo.
echo ========================================
echo    ESCOLHA O DESTINO:
echo ========================================
echo.

if %XAMPP_FOUND%==1 (
    echo [1] XAMPP (C:\xampp\htdocs\SITE\)
    echo [2] WAMP (C:\wamp64\www\SITE\)
    echo [3] Ambos
    echo [4] Sair
    echo.
    set /p choice="Escolha (1-4): "
    
    if "%choice%"=="1" goto deploy_xampp
    if "%choice%"=="2" goto deploy_wamp
    if "%choice%"=="3" goto deploy_both
    if "%choice%"=="4" goto exit
) else if %WAMP_FOUND%==1 (
    echo [1] WAMP (C:\wamp64\www\SITE\)
    echo [2] Sair
    echo.
    set /p choice="Escolha (1-2): "
    
    if "%choice%"=="1" goto deploy_wamp
    if "%choice%"=="2" goto exit
) else (
    echo ❌ Nenhum servidor encontrado!
    echo.
    echo Para instalar:
    echo - XAMPP: https://www.apachefriends.org/download.html
    echo - WAMP: https://www.wampserver.com/
    echo.
    goto exit
)

:deploy_xampp
echo.
echo ========================================
echo    DEPLOY PARA XAMPP
echo ========================================
echo.

echo 1. Criando pasta SITE em C:\xampp\htdocs\...
if not exist "C:\xampp\htdocs\SITE" mkdir "C:\xampp\htdocs\SITE"

echo 2. Copiando ficheiros HTML...
copy "*.html" "C:\xampp\htdocs\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros HTML copiados

echo 3. Copiando ficheiros PHP...
copy "*.php" "C:\xampp\htdocs\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros PHP copiados

echo 4. Copiando ficheiros CSS...
copy "*.css" "C:\xampp\htdocs\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros CSS copiados

echo 5. Copiando ficheiros JavaScript...
copy "*.js" "C:\xampp\htdocs\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros JavaScript copiados

echo 6. Copiando ficheiros SQL...
copy "*.sql" "C:\xampp\htdocs\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros SQL copiados

echo 7. Copiando ficheiros de configuração...
copy "*.md" "C:\xampp\htdocs\SITE\" >nul 2>&1
copy "*.txt" "C:\xampp\htdocs\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros de configuração copiados

echo 8. Copiando pasta de imagens...
if exist "Imagens" (
    xcopy "Imagens" "C:\xampp\htdocs\SITE\Imagens\" /E /I /Q >nul 2>&1
    if %errorlevel%==0 echo ✅ Pasta de imagens copiada
) else (
    echo ⚠️ Pasta de imagens nao encontrada
)

echo 9. Copiando pasta docker (se existir)...
if exist "docker" (
    xcopy "docker" "C:\xampp\htdocs\SITE\docker\" /E /I /Q >nul 2>&1
    if %errorlevel%==0 echo ✅ Pasta docker copiada
)

echo 10. Configurando permissoes...
icacls "C:\xampp\htdocs\SITE" /grant Everyone:F /T >nul 2>&1
echo ✅ Permissoes configuradas

echo.
echo ✅ Deploy para XAMPP concluido!
echo.
echo URLs disponiveis:
echo - Site: http://localhost/SITE/
echo - Blog: http://localhost/SITE/blog.php
echo - Admin: http://localhost/SITE/admin.php
echo - phpMyAdmin: http://localhost/phpmyadmin
echo.

if "%choice%"=="3" goto deploy_wamp
goto success

:deploy_wamp
echo.
echo ========================================
echo    DEPLOY PARA WAMP
echo ========================================
echo.

echo 1. Criando pasta SITE em C:\wamp64\www\...
if not exist "C:\wamp64\www\SITE" mkdir "C:\wamp64\www\SITE"

echo 2. Copiando ficheiros HTML...
copy "*.html" "C:\wamp64\www\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros HTML copiados

echo 3. Copiando ficheiros PHP...
copy "*.php" "C:\wamp64\www\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros PHP copiados

echo 4. Copiando ficheiros CSS...
copy "*.css" "C:\wamp64\www\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros CSS copiados

echo 5. Copiando ficheiros JavaScript...
copy "*.js" "C:\wamp64\www\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros JavaScript copiados

echo 6. Copiando ficheiros SQL...
copy "*.sql" "C:\wamp64\www\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros SQL copiados

echo 7. Copiando ficheiros de configuração...
copy "*.md" "C:\wamp64\www\SITE\" >nul 2>&1
copy "*.txt" "C:\wamp64\www\SITE\" >nul 2>&1
if %errorlevel%==0 echo ✅ Ficheiros de configuração copiados

echo 8. Copiando pasta de imagens...
if exist "Imagens" (
    xcopy "Imagens" "C:\wamp64\www\SITE\Imagens\" /E /I /Q >nul 2>&1
    if %errorlevel%==0 echo ✅ Pasta de imagens copiada
) else (
    echo ⚠️ Pasta de imagens nao encontrada
)

echo 9. Copiando pasta docker (se existir)...
if exist "docker" (
    xcopy "docker" "C:\wamp64\www\SITE\docker\" /E /I /Q >nul 2>&1
    if %errorlevel%==0 echo ✅ Pasta docker copiada
)

echo 10. Configurando permissoes...
icacls "C:\wamp64\www\SITE" /grant Everyone:F /T >nul 2>&1
echo ✅ Permissoes configuradas

echo.
echo ✅ Deploy para WAMP concluido!
echo.
echo URLs disponiveis:
echo - Site: http://localhost/SITE/
echo - Blog: http://localhost/SITE/blog.php
echo - Admin: http://localhost/SITE/admin.php
echo - phpMyAdmin: http://localhost/phpmyadmin
echo.

goto success

:deploy_both
echo.
echo ========================================
echo    DEPLOY PARA AMBOS
echo ========================================
echo.

call :deploy_xampp
call :deploy_wamp

goto success

:success
echo.
echo ========================================
echo    DEPLOY CONCLUIDO COM SUCESSO!
echo ========================================
echo.
echo Proximos passos:
echo.
echo 1. Iniciar servidor (Apache + MySQL):
echo    - XAMPP: Abrir XAMPP Control Panel
echo    - WAMP: Abrir WAMP Server
echo.
echo 2. Configurar base de dados:
echo    - Abrir phpMyAdmin
echo    - Criar base de dados: paula_lopes_blog
echo    - Importar ficheiro database.sql
echo.
echo 3. Acessar o site:
echo    - Site: http://localhost/SITE/
echo    - Admin: http://localhost/SITE/admin.php
echo.
echo 4. Credenciais de admin:
echo    - Utilizador: admin
echo    - Palavra-passe: admin123
echo.

echo Deseja abrir o phpMyAdmin agora? (s/n)
set /p open_pma="> "
if /i "%open_pma%"=="s" (
    start http://localhost/phpmyadmin
)

echo.
echo Deseja abrir o site agora? (s/n)
set /p open_site="> "
if /i "%open_site%"=="s" (
    start http://localhost/SITE/
)

goto end

:exit
echo.
echo Deploy cancelado.
echo.

:end
echo.
echo Obrigado por usar o sistema Paula Lopes!
echo.
pause
exit
