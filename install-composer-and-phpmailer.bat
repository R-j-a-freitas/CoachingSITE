@echo off
echo ========================================
echo Instalacao Composer + PHPMailer
echo ========================================
echo.

echo 1. Verificando se o Composer esta instalado...
composer --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Composer ja esta instalado!
    goto :install_phpmailer
)

echo ❌ Composer nao encontrado!
echo.
echo 2. Instalando Composer...
echo.

echo Baixando Composer...
curl -o composer-setup.php https://getcomposer.org/installer

if exist composer-setup.php (
    echo Executando instalacao do Composer...
    php composer-setup.php --install-dir=. --filename=composer.phar
    
    if exist composer.phar (
        echo ✅ Composer instalado com sucesso!
        echo.
        echo 3. Instalando PHPMailer...
        php composer.phar install
        
        if exist "vendor\phpmailer\phpmailer\src\PHPMailer.php" (
            echo ✅ PHPMailer instalado com sucesso!
            echo.
            echo ✅ Instalacao completa!
            echo.
            echo Agora pode testar o envio de emails em:
            echo http://localhost:8000/test-phpmailer.php
        ) else (
            echo ❌ Erro na instalacao do PHPMailer!
        )
    ) else (
        echo ❌ Erro na instalacao do Composer!
    )
    
    echo.
    echo Limpando arquivos temporarios...
    del composer-setup.php 2>nul
) else (
    echo ❌ Erro ao baixar Composer!
    echo.
    echo Instalacao manual necessaria:
    echo 1. Acesse: https://getcomposer.org/download/
    echo 2. Baixe e instale o Composer
    echo 3. Execute este script novamente
)

goto :end

:install_phpmailer
echo.
echo 3. Instalando PHPMailer...
composer install

if exist "vendor\phpmailer\phpmailer\src\PHPMailer.php" (
    echo ✅ PHPMailer instalado com sucesso!
    echo.
    echo ✅ Instalacao completa!
    echo.
    echo Agora pode testar o envio de emails em:
    echo http://localhost:8000/test-phpmailer.php
) else (
    echo ❌ Erro na instalacao do PHPMailer!
)

:end
echo.
pause


