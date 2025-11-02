@echo off
echo ========================================
echo Composer Install - PHPMailer
echo ========================================
echo.

echo Executando composer install...
composer install

echo.
echo Verificando se PHPMailer foi instalado...
if exist "vendor\phpmailer\phpmailer\src\PHPMailer.php" (
    echo ✅ PHPMailer instalado com sucesso!
    echo.
    echo Agora pode testar o envio de emails em:
    echo http://localhost:8000/test-phpmailer.php
) else (
    echo ❌ PHPMailer não foi instalado!
    echo.
    echo Verifique se o Composer está instalado e tente novamente.
)

echo.
pause


