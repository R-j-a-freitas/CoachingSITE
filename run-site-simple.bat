@echo off
title Paula Lopes - Site Simples
color 0A

echo.
echo ========================================
echo    PAULA LOPES - COACHING EDUCATIVO
echo    Sistema de Blog e Newsletter
echo ========================================
echo.

echo Verificando ambiente...
echo.

REM Verificar se XAMPP esta instalado
if exist "C:\xampp\php\php.exe" (
    echo ✅ XAMPP encontrado!
    echo.
    echo Iniciando servidor PHP...
    echo URL: http://localhost:8000
    echo Para parar: Ctrl+C
    echo.
    C:\xampp\php\php.exe -S localhost:8000
    goto end
)

REM Verificar se WAMP esta instalado
if exist "C:\wamp64\bin\php\php8.2.12\php.exe" (
    echo ✅ WAMP encontrado!
    echo.
    echo Iniciando servidor PHP...
    echo URL: http://localhost:8000
    echo Para parar: Ctrl+C
    echo.
    C:\wamp64\bin\php\php8.2.12\php.exe -S localhost:8000
    goto end
)

REM Tentar PHP no PATH
php -S localhost:8000 2>nul
if %errorlevel%==0 (
    echo ✅ Servidor iniciado com sucesso!
    echo URL: http://localhost:8000
    echo Para parar: Ctrl+C
    goto end
)

echo ❌ PHP nao encontrado!
echo.
echo ========================================
echo    SOLUCOES DISPONIVEIS:
echo ========================================
echo.
echo 1. INSTALAR XAMPP (Recomendado):
echo    - Download: https://www.apachefriends.org/download.html
echo    - Instalar e executar XAMPP Control Panel
echo    - Iniciar Apache e MySQL
echo    - Executar este script novamente
echo.
echo 2. INSTALAR WAMP:
echo    - Download: https://www.wampserver.com/
echo    - Instalar e executar WAMP Server
echo    - Executar este script novamente
echo.
echo 3. ABRIR GUIAS DE AJUDA:
echo    - quick-start.html (Guia visual)
echo    - debug-info.html (Debug completo)
echo    - requirements.md (Documentacao completa)
echo.

echo Abrindo guia de instalacao...
start quick-start.html

:end
echo.
echo Pressione qualquer tecla para sair...
pause >nul
