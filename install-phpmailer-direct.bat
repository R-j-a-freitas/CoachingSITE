@echo off
echo ========================================
echo Instalacao PHPMailer Direta
echo ========================================
echo.

echo 1. Criando estrutura de diretorios...
mkdir PHPMailer\src 2>nul

echo 2. Baixando PHPMailer do GitHub...
curl -o PHPMailer.zip https://github.com/PHPMailer/PHPMailer/archive/refs/heads/master.zip

if exist PHPMailer.zip (
    echo 3. Extraindo PHPMailer...
    powershell -Command "Expand-Archive -Path PHPMailer.zip -DestinationPath . -Force"
    
    echo 4. Movendo arquivos...
    move "PHPMailer-master\src\*" "PHPMailer\src\" 2>nul
    
    echo 5. Limpando arquivos temporarios...
    rmdir /s /q PHPMailer-master 2>nul
    del PHPMailer.zip 2>nul
    
    echo.
    echo ✅ PHPMailer instalado com sucesso!
    echo.
    echo Arquivos instalados:
    echo - PHPMailer\src\PHPMailer.php
    echo - PHPMailer\src\SMTP.php
    echo - PHPMailer\src\Exception.php
    echo.
    echo Agora pode testar o envio de emails em:
    echo http://localhost:8000/test-phpmailer.php
) else (
    echo ❌ Erro ao baixar PHPMailer!
    echo.
    echo Tentando metodo alternativo...
    echo.
    
    echo Baixando via PowerShell...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/PHPMailer/PHPMailer/archive/refs/heads/master.zip' -OutFile 'PHPMailer.zip'"
    
    if exist PHPMailer.zip (
        echo Extraindo PHPMailer...
        powershell -Command "Expand-Archive -Path PHPMailer.zip -DestinationPath . -Force"
        
        echo Movendo arquivos...
        move "PHPMailer-master\src\*" "PHPMailer\src\" 2>nul
        
        echo Limpando arquivos temporarios...
        rmdir /s /q PHPMailer-master 2>nul
        del PHPMailer.zip 2>nul
        
        echo ✅ PHPMailer instalado com sucesso!
    ) else (
        echo ❌ Erro ao baixar PHPMailer!
        echo.
        echo Instalacao manual necessaria:
        echo 1. Acesse: https://github.com/PHPMailer/PHPMailer
        echo 2. Baixe o ZIP
        echo 3. Extraia para PHPMailer\src\
    )
)

echo.
pause


