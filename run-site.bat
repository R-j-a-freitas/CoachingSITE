@echo off
echo ========================================
echo    Paula Lopes - Coaching Educativo
echo    Sistema de Blog e Newsletter
echo ========================================
echo.

echo Verificando se XAMPP esta instalado...
if exist "C:\xampp\php\php.exe" (
    echo ✅ XAMPP encontrado!
    echo.
    echo Iniciando servidor PHP...
    echo URL: http://localhost:8000
    echo.
    echo Para parar o servidor, pressione Ctrl+C
    echo.
    C:\xampp\php\php.exe -S localhost:8000
    goto :end
)

echo Verificando se WAMP esta instalado...
if exist "C:\wamp64\bin\php\php8.2.12\php.exe" (
    echo ✅ WAMP encontrado!
    echo.
    echo Iniciando servidor PHP...
    echo URL: http://localhost:8000
    echo.
    echo Para parar o servidor, pressione Ctrl+C
    echo.
    C:\wamp64\bin\php\php8.2.12\php.exe -S localhost:8000
    goto :end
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
echo    - Copiar ficheiros para C:\xampp\htdocs\SITE\
echo    - Acessar: http://localhost/SITE/
echo.
echo 2. INSTALAR WAMP:
echo    - Download: https://www.wampserver.com/
echo    - Instalar e executar WAMP Server
echo    - Copiar ficheiros para C:\wamp64\www\SITE\
echo    - Acessar: http://localhost/SITE/
echo.
echo 3. INSTALAR PHP STANDALONE:
echo    - Download: https://www.php.net/downloads
echo    - Adicionar ao PATH do Windows
echo    - Executar: php -S localhost:8000
echo.
echo ========================================
echo    FICHEIROS DE AJUDA:
echo ========================================
echo.
echo - quick-start.html (Guia visual)
echo - debug-info.html (Debug completo)
echo - fix-common-issues.php (Correcao automatica)
echo - setup-guide.md (Documentacao)
echo.
echo Pressione qualquer tecla para abrir o guia visual...
pause >nul
start quick-start.html

:end
pause
