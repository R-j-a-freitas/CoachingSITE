@echo off
echo ========================================
echo Instalacao Completa - Paula Lopes Coaching
echo ========================================
echo.

echo 1. Instalando PHPMailer e dependencias...
composer install

echo.
echo 2. Verificando instalacao...
if exist "vendor\phpmailer\phpmailer\src\PHPMailer.php" (
    echo ✅ PHPMailer instalado!
) else (
    echo ❌ Erro na instalacao do PHPMailer!
    goto :error
)

if exist "vendor\autoload.php" (
    echo ✅ Autoloader do Composer criado!
) else (
    echo ❌ Erro no autoloader!
    goto :error
)

echo.
echo ✅ Instalacao completa com sucesso!
echo.
echo Agora pode usar o sistema:
echo - Site: http://localhost:8000/
echo - Admin: http://localhost:8000/admin.php
echo - Teste Email: http://localhost:8000/test-phpmailer.php
echo.
goto :end

:error
echo.
echo ❌ Erro na instalacao!
echo.
echo Verifique se o Composer esta instalado:
echo https://getcomposer.org/download/
echo.

:end
pause


