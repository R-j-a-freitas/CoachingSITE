@echo off
title Paula Lopes - Configurar Email
color 0A

echo.
echo ========================================
echo    PAULA LOPES - CONFIGURAR EMAIL
echo    Sistema de Blog e Newsletter
echo ========================================
echo.

echo Verificando configuração de email...
echo.

REM Verificar se PHP está disponível
php --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ PHP não encontrado!
    echo.
    echo Para resolver:
    echo 1. Instale XAMPP ou WAMP
    echo 2. Adicione PHP ao PATH do sistema
    echo 3. Execute este script novamente
    echo.
    goto exit
)

echo ✅ PHP encontrado
echo.

echo ========================================
echo    CONFIGURAÇÃO DE EMAIL
echo ========================================
echo.

echo 1. Testando configuração atual...
php -r "echo 'SMTP: ' . ini_get('SMTP') . PHP_EOL; echo 'SMTP Port: ' . ini_get('smtp_port') . PHP_EOL; echo 'Sendmail From: ' . ini_get('sendmail_from') . PHP_EOL;"

echo.
echo 2. Configurando SMTP via ini_set...
php -r "ini_set('SMTP', 'smtp.gmail.com'); ini_set('smtp_port', '587'); ini_set('sendmail_from', 'coachpaulalopes@gmail.com'); echo '✅ SMTP configurado via ini_set';"

echo.
echo 3. Testando envio de email...
echo.
echo Deseja enviar um email de teste? (s/n)
set /p send_test="> "
if /i "%send_test%"=="s" (
    echo.
    set /p test_email="Email de teste: "
    if not "%test_email%"=="" (
        php -r "
        \$to = '%test_email%';
        \$subject = 'Teste de Email - Paula Lopes';
        \$message = 'Este é um email de teste do sistema Paula Lopes Coaching Educativo.';
        \$headers = 'From: coachpaulalopes@gmail.com';
        
        if (mail(\$to, \$subject, \$message, \$headers)) {
            echo '✅ Email enviado com sucesso!';
        } else {
            echo '❌ Erro ao enviar email';
        }
        "
    )
)

echo.
echo ========================================
echo    CONFIGURAÇÃO CONCLUIDA!
echo ========================================
echo.
echo Próximos passos:
echo.
echo 1. Configurar credenciais de email:
echo    - Editar config.php
echo    - Inserir email e palavra-passe reais
echo.
echo 2. Testar envio de newsletter:
echo    - Acessar admin.php
echo    - Ir para tab Newsletter
echo    - Enviar newsletter de teste
echo.
echo 3. Se ainda houver problemas:
echo    - Usar Gmail com senha de app
echo    - Ou configurar servidor SMTP externo
echo.

echo Deseja abrir o painel administrativo? (s/n)
set /p open_admin="> "
if /i "%open_admin%"=="s" (
    start http://localhost:8000/admin.php
)

goto end

:exit
echo.
echo Configuração cancelada.
echo.

:end
echo.
echo Obrigado por usar o sistema Paula Lopes!
echo.
pause
exit
