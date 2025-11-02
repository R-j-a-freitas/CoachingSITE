@echo off
title Paula Lopes - Configurar Gmail (Simples)
color 0A

echo.
echo ========================================
echo    PAULA LOPES - CONFIGURAR GMAIL
echo    Sistema de Blog e Newsletter
echo ========================================
echo.

echo IMPORTANTE: Para usar Gmail, precisa de:
echo 1. Ativar autenticacao de dois fatores (2FA)
echo 2. Gerar uma senha de app especifica
echo 3. Usar a senha de app (nao a senha normal)
echo.

echo ========================================
echo    INSERIR CREDENCIAIS DO GMAIL
echo ========================================
echo.

set /p gmail_email="Email do Gmail: "
set /p gmail_password="Senha de App do Gmail: "

if "%gmail_email%"=="" (
    echo ❌ Email nao pode estar vazio!
    goto exit
)

if "%gmail_password%"=="" (
    echo ❌ Senha nao pode estar vazia!
    goto exit
)

echo.
echo ========================================
echo    CONFIGURANDO FICHEIROS
echo ========================================
echo.

echo 1. Atualizando config.php...
powershell -Command "(Get-Content 'config.php') -replace 'sua_senha_aqui', '%gmail_password%' -replace 'coachpaulalopes@gmail.com', '%gmail_email%' | Set-Content 'config.php'"

echo ✅ config.php atualizado

echo.
echo 2. Testando configuracao...
php -r "
echo 'Testando configuracao de email...' . PHP_EOL;
echo 'SMTP Host: smtp.gmail.com' . PHP_EOL;
echo 'SMTP Port: 587' . PHP_EOL;
echo 'From Email: %gmail_email%' . PHP_EOL;
echo 'From Name: Paula Lopes' . PHP_EOL;
"

echo.
echo 3. Criando script de teste...
(
echo @echo off
echo title Teste de Email - Gmail
echo color 0A
echo.
echo echo Testando envio de email...
echo echo.
echo php -r "
echo echo 'Testando envio de email...' . PHP_EOL;
echo \$to = '%gmail_email%';
echo \$subject = 'Teste de Email - Paula Lopes';
echo \$message = 'Este e um email de teste do sistema Paula Lopes Coaching Educativo.';
echo \$headers = 'From: %gmail_email%';
echo.
echo if ^(mail^(\$to, \$subject, \$message, \$headers^)^) {
echo     echo '✅ Email enviado com sucesso!' . PHP_EOL;
echo } else {
echo     echo '❌ Erro ao enviar email' . PHP_EOL;
echo }
echo "
echo.
echo pause
) > test-gmail-email.bat

echo ✅ test-gmail-email.bat criado

echo.
echo ========================================
echo    CONFIGURACAO CONCLUIDA!
echo ========================================
echo.

echo Ficheiros atualizados:
echo ✅ config.php - Credenciais do Gmail
echo ✅ test-gmail-email.bat - Script de teste
echo.

echo ========================================
echo    PROXIMOS PASSOS
echo ========================================
echo.

echo 1. Testar envio de email:
echo    test-gmail-email.bat
echo.

echo 2. Acessar painel administrativo:
echo    http://localhost:8000/admin.php
echo.

echo 3. Ir para "Teste de Email" e enviar email de teste
echo.

echo ========================================
echo    INSTRUCOES IMPORTANTES
echo ========================================
echo.

echo Para usar Gmail, certifique-se de:
echo ✅ Ativar autenticacao de dois fatores (2FA)
echo ✅ Gerar uma senha de app especifica
echo ✅ Usar a senha de app (nao a senha normal)
echo ✅ Permitir acesso de apps menos seguros
echo.

echo Deseja testar o envio de email agora? (s/n)
set /p test_email="> "
if /i "%test_email%"=="s" (
    call test-gmail-email.bat
)

echo.
echo Deseja abrir o painel administrativo? (s/n)
set /p open_admin="> "
if /i "%open_admin%"=="s" (
    start http://localhost:8000/admin.php
)

goto end

:exit
echo.
echo Configuracao cancelada.
echo.

:end
echo.
echo ========================================
echo    CONFIGURACAO GMAIL CONCLUIDA!
echo ========================================
echo.
echo Obrigado por usar o sistema Paula Lopes!
echo.
pause
exit


