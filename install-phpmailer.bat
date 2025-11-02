@echo off
echo ========================================
echo Instalacao PHPMailer - Paula Lopes Coaching
echo ========================================
echo.

echo Verificando se o Composer esta disponivel...
composer --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Composer nao encontrado!
    echo.
    echo Para instalar o Composer:
    echo 1. Acesse: https://getcomposer.org/download/
    echo 2. Baixe e instale o Composer
    echo 3. Execute este script novamente
    echo.
    pause
    exit /b 1
)

echo ✅ Composer encontrado!
echo.

echo Instalando PHPMailer...
composer require phpmailer/phpmailer

if %errorlevel% equ 0 (
    echo.
    echo ✅ PHPMailer instalado com sucesso!
    echo.
    echo Agora pode testar o envio de emails em:
    echo http://localhost:8000/test-phpmailer.php
    echo.
) else (
    echo.
    echo ❌ Erro ao instalar PHPMailer!
    echo.
    echo Tentando instalacao manual...
    echo.
    
    echo Criando diretorio PHPMailer...
    mkdir PHPMailer\src 2>nul
    
    echo Baixando PHPMailer...
    curl -o PHPMailer.zip https://github.com/PHPMailer/PHPMailer/archive/refs/heads/master.zip
    
    if exist PHPMailer.zip (
        echo Extraindo PHPMailer...
        powershell -Command "Expand-Archive -Path PHPMailer.zip -DestinationPath . -Force"
        
        echo Movendo arquivos...
        move "PHPMailer-master\src\*" "PHPMailer\src\" 2>nul
        
        echo Limpando arquivos temporarios...
        rmdir /s /q PHPMailer-master 2>nul
        del PHPMailer.zip 2>nul
        
        echo ✅ PHPMailer instalado manualmente!
    ) else (
        echo ❌ Erro ao baixar PHPMailer!
        echo.
        echo Instalacao manual falhou.
        echo Tente instalar o Composer e execute novamente.
    )
)

echo.
pause


