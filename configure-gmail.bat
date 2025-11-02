@echo off
title Paula Lopes - Configurar Gmail Automaticamente
color 0A

echo.
echo  ██████╗  █████╗ ██╗   ██╗██╗      █████╗     ██╗      ██████╗ ██████╗ ██████╗ ███████╗
echo  ██╔══██╗██╔══██╗██║   ██║██║     ██╔══██╗    ██║     ██╔═══██╗██╔══██╗██╔══██╗██╔════╝
echo  ██████╔╝███████║██║   ██║██║     ███████║    ██║     ██║   ██║██████╔╝██║  ██║█████╗  
echo  ██╔═══╝ ██╔══██║██║   ██║██║     ██╔══██║    ██║     ██║   ██║██╔═══╝ ██║  ██║██╔══╝  
echo  ██║     ██║  ██║╚██████╔╝███████╗██║  ██║    ███████╗╚██████╔╝██║     ██████╔╝███████╗
echo  ╚═╝     ╚═╝  ╚═╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝    ╚══════╝ ╚═════╝ ╚═╝     ╚═════╝ ╚══════╝
echo.
echo                    ███████╗██╗████████╗███████╗
echo                    ██╔════╝██║╚══██╔══╝██╔════╝
echo                    ███████╗██║   ██║   █████╗  
echo                    ╚════██║██║   ██║   ██╔══╝  
echo                    ███████║██║   ██║   ███████╗
echo                    ╚══════╝╚═╝   ╚═╝   ╚══════╝
echo.
echo ========================================
echo    CONFIGURACAO AUTOMATICA DO GMAIL
echo    Paula Lopes - Coaching Educativo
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

echo 1. Configurando config.php...
(
echo ^<?php
echo session_start^(^);
echo require_once 'config.php'^;
echo.
echo // Configuracoes de email
echo define^('SMTP_HOST', 'smtp.gmail.com'^);
echo define^('SMTP_PORT', 587^);
echo define^('SMTP_USERNAME', '%gmail_email%'^);
echo define^('SMTP_PASSWORD', '%gmail_password%'^);
echo define^('FROM_EMAIL', '%gmail_email%'^);
echo define^('FROM_NAME', 'Paula Lopes'^);
echo.
echo // Configuracoes adicionais de email
echo define^('USE_SMTP', true^);
echo define^('SMTP_SECURE', 'tls'^);
echo define^('SMTP_DEBUG', false^);
echo.
echo // Configuracoes de fallback
echo define^('FALLBACK_EMAIL', '%gmail_email%'^);
echo define^('FALLBACK_NAME', 'Paula Lopes - Sistema'^);
echo.
echo // Configuracoes de seguranca
echo define^('ADMIN_USERNAME', 'admin'^);
echo define^('ADMIN_PASSWORD', 'admin123'^);
echo.
echo // Funcao para conectar a base de dados
echo function getDBConnection^(^) {
echo     try {
echo         $pdo = new PDO^("mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=utf8", DB_USER, DB_PASS^);
echo         $pdo-^>setAttribute^(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION^);
echo         return $pdo;
echo     } catch^(PDOException $e^) {
echo         die^("Erro na conexao: " . $e-^>getMessage^(^)^);
echo     }
echo }
echo.
echo // Funcao para gerar slug
echo function generateSlug^($title^) {
echo     $slug = strtolower^($title^);
echo     $slug = preg_replace^('/[^a-z0-9\s-]/', '', $slug^);
echo     $slug = preg_replace^('/[\s-]+/', '-', $slug^);
echo     $slug = trim^($slug, '-'^);
echo     return $slug;
echo }
echo.
echo // Funcao para enviar email com multiplas opcoes
echo function sendEmail^($to, $subject, $message, $isHTML = true^) {
echo     // Tentar diferentes metodos de envio
echo     
echo     // Metodo 1: SMTP via PHPMailer ^(se disponivel^)
echo     if ^(file_exists^('phpmailer-setup.php'^)^) {
echo         include_once 'phpmailer-setup.php';
echo         if ^(function_exists^('sendEmailSMTP'^)^) {
echo             $result = sendEmailSMTP^($to, $subject, $message, $isHTML^);
echo             if ^($result^) {
echo                 return true;
echo             }
echo         }
echo     }
echo     
echo     // Metodo 2: Usar configuracao SMTP personalizada
echo     if ^(defined^('USE_SMTP'^) ^&^& USE_SMTP^) {
echo         return sendEmailViaSMTP^($to, $subject, $message, $isHTML^);
echo     }
echo     
echo     // Metodo 3: Usar funcao mail^(^) nativa ^(fallback^)
echo     return sendEmailNative^($to, $subject, $message, $isHTML^);
echo }
echo.
echo // Funcao para envio via SMTP personalizado
echo function sendEmailViaSMTP^($to, $subject, $message, $isHTML = true^) {
echo     // Configurar SMTP via ini_set
echo     ini_set^('SMTP', SMTP_HOST^);
echo     ini_set^('smtp_port', SMTP_PORT^);
echo     ini_set^('sendmail_from', FROM_EMAIL^);
echo     
echo     $headers = "From: " . FROM_NAME . " ^<" . FROM_EMAIL . "^>\r\n";
echo     $headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
echo     $headers .= "X-Mailer: PHP/" . phpversion^(^) . "\r\n";
echo     
echo     if ^($isHTML^) {
echo         $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
echo     }
echo     
echo     return mail^($to, $subject, $message, $headers^);
echo }
echo.
echo // Funcao para envio nativo ^(fallback^)
echo function sendEmailNative^($to, $subject, $message, $isHTML = true^) {
echo     $headers = "From: " . FROM_NAME . " ^<" . FROM_EMAIL . "^>\r\n";
echo     $headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
echo     $headers .= "X-Mailer: PHP/" . phpversion^(^) . "\r\n";
echo     
echo     if ^($isHTML^) {
echo         $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
echo     }
echo     
echo     return mail^($to, $subject, $message, $headers^);
echo }
echo.
echo // Funcao para verificar se e admin
echo function isAdmin^(^) {
echo     return isset^($_SESSION['admin_logged_in']^) ^&^& $_SESSION['admin_logged_in'] === true;
echo }
echo.
echo // Funcao para fazer login de admin
echo function adminLogin^($username, $password^) {
echo     if ^($username === ADMIN_USERNAME ^&^& $password === ADMIN_PASSWORD^) {
echo         $_SESSION['admin_logged_in'] = true;
echo         return true;
echo     }
echo     return false;
echo }
echo.
echo // Funcao para logout de admin
echo function adminLogout^(^) {
echo     unset^($_SESSION['admin_logged_in']^);
echo     session_destroy^(^);
echo }
echo ?^>
) > config-gmail.php

echo ✅ config-gmail.php criado

echo.
echo 2. Configurando email-config.php...
(
echo ^<?php
echo // Configuracao de Email - Paula Lopes Coaching Educativo
echo // Este ficheiro contem configuracoes avancadas para envio de emails
echo.
echo // Configuracoes SMTP principais
echo $email_config = [
echo     'smtp_host' =^> 'smtp.gmail.com',
echo     'smtp_port' =^> 587,
echo     'smtp_username' =^> '%gmail_email%',
echo     'smtp_password' =^> '%gmail_password%',
echo     'smtp_secure' =^> 'tls',
echo     'from_email' =^> '%gmail_email%',
echo     'from_name' =^> 'Paula Lopes',
echo     'reply_to' =^> '%gmail_email%',
echo     'charset' =^> 'UTF-8',
echo     'debug' =^> false
echo ];
echo.
echo // Configuracoes alternativas ^(fallback^)
echo $email_fallback = [
echo     'smtp_host' =^> 'smtp.office365.com',
echo     'smtp_port' =^> 587,
echo     'smtp_username' =^> '%gmail_email%',
echo     'smtp_password' =^> '%gmail_password%',
echo     'smtp_secure' =^> 'tls',
echo     'from_email' =^> '%gmail_email%',
echo     'from_name' =^> 'Paula Lopes',
echo     'reply_to' =^> '%gmail_email%'
echo ];
echo.
echo // Funcao para testar configuracao de email
echo function testEmailConfiguration^(^) {
echo     global $email_config;
echo     
echo     echo "^<h3^>Teste de Configuracao de Email^</h3^>";
echo     echo "^<p^>^<strong^>SMTP Host:^</strong^> " . $email_config['smtp_host'] . "^</p^>";
echo     echo "^<p^>^<strong^>SMTP Port:^</strong^> " . $email_config['smtp_port'] . "^</p^>";
echo     echo "^<p^>^<strong^>From Email:^</strong^> " . $email_config['from_email'] . "^</p^>";
echo     echo "^<p^>^<strong^>From Name:^</strong^> " . $email_config['from_name'] . "^</p^>";
echo     
echo     // Testar se as extensoes necessarias estao disponiveis
echo     $extensions = ['openssl', 'curl', 'mbstring'];
echo     echo "^<h4^>Extensoes PHP:^</h4^>";
echo     foreach ^($extensions as $ext^) {
echo         $status = extension_loaded^($ext^) ? '✅ Disponivel' : '❌ Nao disponivel';
echo         echo "^<p^>^<strong^>$ext:^</strong^> $status^</p^>";
echo     }
echo     
echo     // Testar conectividade SMTP
echo     echo "^<h4^>Teste de Conectividade:^</h4^>";
echo     $connection = @fsockopen^($email_config['smtp_host'], $email_config['smtp_port'], $errno, $errstr, 10^);
echo     if ^($connection^) {
echo         echo "^<p^>✅ Conexao SMTP estabelecida^</p^>";
echo         fclose^($connection^);
echo     } else {
echo         echo "^<p^>❌ Erro de conexao: $errstr ^($errno^)^</p^>";
echo     }
echo }
echo.
echo // Funcao para enviar email de teste
echo function sendTestEmail^($to_email, $to_name = ''^) {
echo     global $email_config;
echo     
echo     $subject = 'Teste de Email - Paula Lopes Coaching Educativo';
echo     $message = '
echo     ^<html^>
echo     ^<head^>
echo         ^<title^>Teste de Email^</title^>
echo     ^</head^>
echo     ^<body^>
echo         ^<h2^>Teste de Email^</h2^>
echo         ^<p^>Este e um email de teste do sistema Paula Lopes Coaching Educativo.^</p^>
echo         ^<p^>^<strong^>Data:^</strong^> ' . date^('d/m/Y H:i:s'^) . '^</p^>';
echo     $message .= '^<p^>^<strong^>Para:^</strong^> ' . $to_name . ' ^(' . $to_email . '^)^</p^>';
echo     $message .= '^<hr^>
echo         ^<p^>^<em^>Se recebeu este email, a configuracao esta funcionando corretamente!^</em^>^</p^>
echo     ^</body^>
echo     ^</html^>';
echo     
echo     // Usar a funcao sendEmail do config.php
echo     require_once 'config.php';
echo     return sendEmail^($to_email, $subject, $message, true^);
echo }
echo.
echo // Funcao para configurar SMTP via ini_set
echo function configureSMTP^(^) {
echo     global $email_config;
echo     
echo     // Configurar SMTP
echo     ini_set^('SMTP', $email_config['smtp_host']^);
echo     ini_set^('smtp_port', $email_config['smtp_port']^);
echo     ini_set^('sendmail_from', $email_config['from_email']^);
echo     
echo     // Configuracoes adicionais
echo     ini_set^('mail.add_x_header', 'On'^);
echo     ini_set^('mail.log', 'email.log'^);
echo     
echo     return true;
echo }
echo.
echo // Funcao para obter configuracao atual
echo function getEmailConfig^(^) {
echo     global $email_config;
echo     return $email_config;
echo }
echo.
echo // Funcao para atualizar configuracao
echo function updateEmailConfig^($new_config^) {
echo     global $email_config;
echo     $email_config = array_merge^($email_config, $new_config^);
echo     return true;
echo }
echo.
echo // Auto-configurar SMTP se solicitado
echo if ^(isset^($_GET['configure_smtp']^)^) {
echo     configureSMTP^(^);
echo     echo "^<p^>✅ SMTP configurado via ini_set^</p^>";
echo }
echo.
echo // Testar configuracao se solicitado
echo if ^(isset^($_GET['test_email']^)^) {
echo     testEmailConfiguration^(^);
echo }
echo.
echo // Enviar email de teste se solicitado
echo if ^(isset^($_POST['send_test_email']^)^) {
echo     $to_email = $_POST['test_email'] ?? '';
echo     $to_name = $_POST['test_name'] ?? '';
echo     
echo     if ^($to_email^) {
echo         $result = sendTestEmail^($to_email, $to_name^);
echo         if ^($result^) {
echo             echo "^<p^>✅ Email de teste enviado com sucesso!^</p^>";
echo         } else {
echo             echo "^<p^>❌ Erro ao enviar email de teste^</p^>";
echo         }
echo     }
echo }
echo ?^>
) > email-config-gmail.php

echo ✅ email-config-gmail.php criado

echo.
echo 3. Configurando phpmailer-setup.php...
(
echo ^<?php
echo // Configuracao do PHPMailer para envio de emails
echo // Este ficheiro deve ser incluido antes de usar as funcoes de email
echo.
echo // Verificar se PHPMailer esta disponivel
echo if ^(!class_exists^('PHPMailer\PHPMailer\PHPMailer'^)^) {
echo     // Se PHPMailer nao estiver instalado, usar funcao de fallback
echo     function sendEmailSMTP^($to, $subject, $message, $isHTML = true^) {
echo         // Usar a funcao mail^(^) nativa como fallback
echo         $headers = "From: " . FROM_NAME . " ^<" . FROM_EMAIL . "^>\r\n";
echo         $headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
echo         $headers .= "X-Mailer: PHP/" . phpversion^(^) . "\r\n";
echo         
echo         if ^($isHTML^) {
echo             $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
echo         }
echo         
echo         return mail^($to, $subject, $message, $headers^);
echo     }
echo } else {
echo     // Usar PHPMailer se estiver disponivel
echo     use PHPMailer\PHPMailer\PHPMailer;
echo     use PHPMailer\PHPMailer\SMTP;
echo     use PHPMailer\PHPMailer\Exception;
echo     
echo     function sendEmailSMTP^($to, $subject, $message, $isHTML = true^) {
echo         $mail = new PHPMailer^(true^);
echo         
echo         try {
echo             // Configuracoes do servidor
echo             $mail-^>isSMTP^(^);
echo             $mail-^>Host = SMTP_HOST;
echo             $mail-^>SMTPAuth = true;
echo             $mail-^>Username = SMTP_USERNAME;
echo             $mail-^>Password = SMTP_PASSWORD;
echo             $mail-^>SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
echo             $mail-^>Port = SMTP_PORT;
echo             
echo             // Remetente
echo             $mail-^>setFrom^(FROM_EMAIL, FROM_NAME^);
echo             
echo             // Destinatario
echo             $mail-^>addAddress^($to^);
echo             
echo             // Conteudo
echo             $mail-^>isHTML^($isHTML^);
echo             $mail-^>Subject = $subject;
echo             $mail-^>Body = $message;
echo             
echo             // Enviar
echo             return $mail-^>send^(^);
echo             
echo         } catch ^(Exception $e^) {
echo             error_log^("Erro ao enviar email: " . $mail-^>ErrorInfo^);
echo             return false;
echo         }
echo     }
echo }
echo ?^>
) > phpmailer-setup-gmail.php

echo ✅ phpmailer-setup-gmail.php criado

echo.
echo 4. Configurando php-email.ini...
(
echo ; Configuracao de Email para Paula Lopes Coaching Educativo
echo ; Este ficheiro deve ser copiado para a pasta do PHP ou incluido no php.ini
echo.
echo ; Configuracoes SMTP
echo SMTP = smtp.gmail.com
echo smtp_port = 587
echo sendmail_from = %gmail_email%
echo.
echo ; Configuracoes de email
echo mail.add_x_header = On
echo mail.log = email.log
echo.
echo ; Configuracoes de seguranca
echo allow_url_fopen = On
echo allow_url_include = Off
echo.
echo ; Extensoes necessarias
echo extension=openssl
echo extension=curl
echo extension=mbstring
echo.
echo ; Configuracoes de timeout
echo default_socket_timeout = 60
echo max_execution_time = 300
echo.
echo ; Configuracoes de memoria
echo memory_limit = 256M
echo post_max_size = 50M
echo upload_max_filesize = 50M
echo.
echo ; Configuracoes de sessao
echo session.gc_maxlifetime = 7200
echo session.cookie_lifetime = 0
echo.
echo ; Configuracoes de erro
echo log_errors = On
echo error_log = php_errors.log
echo display_errors = Off
echo display_startup_errors = Off
) > php-email-gmail.ini

echo ✅ php-email-gmail.ini criado

echo.
echo 5. Criando script de teste...
(
echo @echo off
echo title Teste de Email - Gmail
echo color 0A
echo.
echo echo Testando configuracao de email...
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

echo Ficheiros criados:
echo ✅ config-gmail.php
echo ✅ email-config-gmail.php
echo ✅ phpmailer-setup-gmail.php
echo ✅ php-email-gmail.ini
echo ✅ test-gmail-email.bat
echo.

echo ========================================
echo    PROXIMOS PASSOS
echo ========================================
echo.

echo 1. Copiar config-gmail.php para config.php:
echo    copy config-gmail.php config.php
echo.

echo 2. Testar envio de email:
echo    test-gmail-email.bat
echo.

echo 3. Acessar painel administrativo:
echo    http://localhost:8000/admin.php
echo.

echo 4. Ir para "Teste de Email" e enviar email de teste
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

echo Deseja copiar config-gmail.php para config.php agora? (s/n)
set /p copy_config="> "
if /i "%copy_config%"=="s" (
    copy config-gmail.php config.php
    echo ✅ config.php atualizado com credenciais do Gmail
)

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


