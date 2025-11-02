@echo off
echo ========================================
echo Instalacao Completa - Paula Lopes Coaching
echo ========================================
echo.

echo 1. Verificando se o Composer esta instalado...
composer --version >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Composer encontrado!
    echo.
    echo 2. Instalando PHPMailer via Composer...
    composer install
    
    if exist "vendor\phpmailer\phpmailer\src\PHPMailer.php" (
        echo ✅ PHPMailer instalado via Composer!
        goto :success
    ) else (
        echo ❌ Erro na instalacao via Composer!
        goto :direct_install
    )
) else (
    echo ❌ Composer nao encontrado!
    echo.
    echo 2. Tentando instalar Composer...
    echo.
    
    echo Baixando Composer...
    curl -o composer-setup.php https://getcomposer.org/installer
    
    if exist composer-setup.php (
        echo Executando instalacao do Composer...
        php composer-setup.php --install-dir=. --filename=composer.phar
        
        if exist composer.phar (
            echo ✅ Composer instalado!
            echo.
            echo 3. Instalando PHPMailer...
            php composer.phar install
            
            if exist "vendor\phpmailer\phpmailer\src\PHPMailer.php" (
                echo ✅ PHPMailer instalado via Composer!
                goto :success
            ) else (
                echo ❌ Erro na instalacao via Composer!
                goto :direct_install
            )
        ) else (
            echo ❌ Erro na instalacao do Composer!
            goto :direct_install
        )
        
        del composer-setup.php 2>nul
    ) else (
        echo ❌ Erro ao baixar Composer!
        goto :direct_install
    )
)

:direct_install
echo.
echo 4. Instalacao direta do PHPMailer...
echo.

echo Criando estrutura de diretorios...
mkdir PHPMailer\src 2>nul

echo Baixando PHPMailer do GitHub...
curl -o PHPMailer.zip https://github.com/PHPMailer/PHPMailer/archive/refs/heads/master.zip

if exist PHPMailer.zip (
    echo Extraindo PHPMailer...
    powershell -Command "Expand-Archive -Path PHPMailer.zip -DestinationPath . -Force"
    
    echo Movendo arquivos...
    move "PHPMailer-master\src\*" "PHPMailer\src\" 2>nul
    
    echo Limpando arquivos temporarios...
    rmdir /s /q PHPMailer-master 2>nul
    del PHPMailer.zip 2>nul
    
    if exist "PHPMailer\src\PHPMailer.php" (
        echo ✅ PHPMailer instalado diretamente!
        goto :success
    ) else (
        echo ❌ Erro na instalacao direta!
        goto :error
    )
) else (
    echo ❌ Erro ao baixar PHPMailer!
    goto :error
)

:success
echo.
echo ✅ Instalacao completa com sucesso!
echo.
echo Agora pode usar o sistema:
echo - Site: http://localhost:8000/
echo - Admin: http://localhost:8000/admin.php
echo - Teste Email: http://localhost:8000/test-phpmailer.php
echo - Teste Instalacao: http://localhost:8000/test-installation.php
echo.
goto :end

:error
echo.
echo ❌ Erro na instalacao!
echo.
echo Instalacao manual necessaria:
echo 1. Acesse: https://getcomposer.org/download/
echo 2. Instale o Composer
echo 3. Execute: composer install
echo.
echo Ou baixe PHPMailer manualmente:
echo 1. Acesse: https://github.com/PHPMailer/PHPMailer
echo 2. Baixe o ZIP
echo 3. Extraia para PHPMailer\src\

:end
pause


