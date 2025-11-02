@echo off
echo ========================================
echo Composer Install - Instalacao Automatica
echo ========================================
echo.

echo Executando composer install...
echo (Este comando vai instalar PHPMailer e todas as dependencias)
echo.

composer install

echo.
echo Verificando instalacao...
if exist "vendor\phpmailer\phpmailer\src\PHPMailer.php" (
    echo ✅ PHPMailer instalado com sucesso!
    echo.
    echo ✅ Todas as dependencias instaladas!
    echo.
    echo Agora pode testar o envio de emails em:
    echo http://localhost:8000/test-phpmailer.php
    echo.
    echo Ou acessar o painel administrativo:
    echo http://localhost:8000/admin.php
) else (
    echo ❌ Erro na instalacao do PHPMailer!
    echo.
    echo Verifique se o Composer esta instalado:
    echo https://getcomposer.org/download/
)

echo.
pause


