@echo off
title Teste de Email - Gmail
color 0A

echo Testando envio de email...
echo.
php -r "
echo 'Testando envio de email...' . PHP_EOL;
\$to = 'coachpaulalopes@gmail.com';
\$subject = 'Teste de Email - Paula Lopes';
\$message = 'Este e um email de teste do sistema Paula Lopes Coaching Educativo.';
\$headers = 'From: coachpaulalopes@gmail.com';

if (mail(\$to, \$subject, \$message, \$headers)) {
    echo '✅ Email enviado com sucesso!' . PHP_EOL;
} else {
    echo '❌ Erro ao enviar email' . PHP_EOL;
}
"

pause
