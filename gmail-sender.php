<?php
// Gmail Sender - Paula Lopes Coaching Educativo
// Implementação robusta para Gmail usando cURL

// Função para enviar email via Gmail usando cURL
function sendEmailGmail($to, $subject, $message, $isHTML = true) {
    // Verificar se as constantes estão definidas
    if (!defined('SMTP_HOST') || !defined('SMTP_PORT') || !defined('SMTP_USERNAME') || !defined('SMTP_PASSWORD')) {
        return false;
    }
    
    $host = SMTP_HOST;
    $port = SMTP_PORT;
    $username = SMTP_USERNAME;
    $password = SMTP_PASSWORD;
    $from_email = defined('FROM_EMAIL') ? FROM_EMAIL : $username;
    $from_name = defined('FROM_NAME') ? FROM_NAME : 'Paula Lopes';
    
    // Preparar headers
    $headers = "From: $from_name <$from_email>\r\n";
    $headers .= "Reply-To: $from_email\r\n";
    $headers .= "X-Mailer: PHP/" . phpversion() . "\r\n";
    
    if ($isHTML) {
        $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
    } else {
        $headers .= "Content-Type: text/plain; charset=UTF-8\r\n";
    }
    
    // Tentar conexão SMTP com cURL
    $ch = curl_init();
    curl_setopt($ch, CURLOPT_URL, "smtps://$host:$port");
    curl_setopt($ch, CURLOPT_MAIL_FROM, $from_email);
    curl_setopt($ch, CURLOPT_MAIL_RCPT, array($to));
    curl_setopt($ch, CURLOPT_USERNAME, $username);
    curl_setopt($ch, CURLOPT_PASSWORD, $password);
    curl_setopt($ch, CURLOPT_USE_SSL, CURLUSESSL_ALL);
    curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
    curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, false);
    curl_setopt($ch, CURLOPT_VERBOSE, true);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
    
    $data = "Subject: $subject\r\n";
    $data .= $headers . "\r\n";
    $data .= $message;
    
    curl_setopt($ch, CURLOPT_POSTFIELDS, $data);
    
    $result = curl_exec($ch);
    $error = curl_error($ch);
    $http_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);
    
    curl_close($ch);
    
    if ($error) {
        error_log("Erro cURL: $error");
        return false;
    }
    
    return $http_code == 200;
}

// Função para enviar email via SMTP com TLS usando sockets
function sendEmailSMTPTLS($to, $subject, $message, $isHTML = true) {
    // Verificar se as constantes estão definidas
    if (!defined('SMTP_HOST') || !defined('SMTP_PORT') || !defined('SMTP_USERNAME') || !defined('SMTP_PASSWORD')) {
        return false;
    }
    
    $host = SMTP_HOST;
    $port = SMTP_PORT;
    $username = SMTP_USERNAME;
    $password = SMTP_PASSWORD;
    $from_email = defined('FROM_EMAIL') ? FROM_EMAIL : $username;
    $from_name = defined('FROM_NAME') ? FROM_NAME : 'Paula Lopes';
    
    // Preparar headers
    $headers = "From: $from_name <$from_email>\r\n";
    $headers .= "Reply-To: $from_email\r\n";
    $headers .= "X-Mailer: PHP/" . phpversion() . "\r\n";
    
    if ($isHTML) {
        $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
    } else {
        $headers .= "Content-Type: text/plain; charset=UTF-8\r\n";
    }
    
    // Tentar conexão SMTP
    $socket = @fsockopen($host, $port, $errno, $errstr, 30);
    if (!$socket) {
        error_log("Erro de conexão SMTP: $errstr ($errno)");
        return false;
    }
    
    // Ler resposta inicial
    $response = fgets($socket, 1024);
    if (substr($response, 0, 3) != '220') {
        fclose($socket);
        return false;
    }
    
    // Enviar comandos SMTP
    $commands = [
        "EHLO " . $host . "\r\n",
        "STARTTLS\r\n",
        "EHLO " . $host . "\r\n",
        "AUTH LOGIN\r\n",
        base64_encode($username) . "\r\n",
        base64_encode($password) . "\r\n",
        "MAIL FROM: <$from_email>\r\n",
        "RCPT TO: <$to>\r\n",
        "DATA\r\n",
        "Subject: $subject\r\n",
        $headers . "\r\n",
        $message . "\r\n",
        ".\r\n",
        "QUIT\r\n"
    ];
    
    foreach ($commands as $command) {
        fputs($socket, $command);
        $response = fgets($socket, 1024);
        
        // Verificar se precisa de STARTTLS
        if (strpos($response, '250-STARTTLS') !== false) {
            // Já enviado STARTTLS, continuar
        } elseif (strpos($response, '530') !== false && strpos($response, 'STARTTLS') !== false) {
            // Precisa de STARTTLS, mas já foi enviado
            continue;
        } elseif (substr($response, 0, 3) == '250' || substr($response, 0, 3) == '334' || substr($response, 0, 3) == '354') {
            // Comando aceito
            continue;
        } else {
            // Erro
            error_log("Erro SMTP: $response");
            fclose($socket);
            return false;
        }
    }
    
    fclose($socket);
    return true;
}

// Função para enviar email via SMTP simples (sem TLS)
function sendEmailSMTPSimple($to, $subject, $message, $isHTML = true) {
    // Verificar se as constantes estão definidas
    if (!defined('SMTP_HOST') || !defined('SMTP_PORT') || !defined('SMTP_USERNAME') || !defined('SMTP_PASSWORD')) {
        return false;
    }
    
    $host = SMTP_HOST;
    $port = SMTP_PORT;
    $username = SMTP_USERNAME;
    $password = SMTP_PASSWORD;
    $from_email = defined('FROM_EMAIL') ? FROM_EMAIL : $username;
    $from_name = defined('FROM_NAME') ? FROM_NAME : 'Paula Lopes';
    
    // Preparar headers
    $headers = "From: $from_name <$from_email>\r\n";
    $headers .= "Reply-To: $from_email\r\n";
    $headers .= "X-Mailer: PHP/" . phpversion() . "\r\n";
    
    if ($isHTML) {
        $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
    } else {
        $headers .= "Content-Type: text/plain; charset=UTF-8\r\n";
    }
    
    // Tentar conexão SMTP
    $socket = @fsockopen($host, $port, $errno, $errstr, 30);
    if (!$socket) {
        error_log("Erro de conexão SMTP: $errstr ($errno)");
        return false;
    }
    
    // Ler resposta inicial
    $response = fgets($socket, 1024);
    if (substr($response, 0, 3) != '220') {
        fclose($socket);
        return false;
    }
    
    // Enviar comandos SMTP básicos
    $commands = [
        "HELO " . $host . "\r\n",
        "MAIL FROM: <$from_email>\r\n",
        "RCPT TO: <$to>\r\n",
        "DATA\r\n",
        "Subject: $subject\r\n",
        $headers . "\r\n",
        $message . "\r\n",
        ".\r\n",
        "QUIT\r\n"
    ];
    
    foreach ($commands as $command) {
        fputs($socket, $command);
        $response = fgets($socket, 1024);
        
        if (substr($response, 0, 3) == '250' || substr($response, 0, 3) == '354') {
            continue;
        } else {
            error_log("Erro SMTP: $response");
            fclose($socket);
            return false;
        }
    }
    
    fclose($socket);
    return true;
}

// Função para testar configuração SMTP
function testSMTPConnection() {
    if (!defined('SMTP_HOST') || !defined('SMTP_PORT')) {
        return false;
    }
    
    $host = SMTP_HOST;
    $port = SMTP_PORT;
    
    $socket = @fsockopen($host, $port, $errno, $errstr, 10);
    if ($socket) {
        fclose($socket);
        return true;
    }
    
    return false;
}

// Função para obter informações SMTP
function getSMTPInfo() {
    return [
        'host' => defined('SMTP_HOST') ? SMTP_HOST : 'Não definido',
        'port' => defined('SMTP_PORT') ? SMTP_PORT : 'Não definido',
        'username' => defined('SMTP_USERNAME') ? SMTP_USERNAME : 'Não definido',
        'from_email' => defined('FROM_EMAIL') ? FROM_EMAIL : 'Não definido',
        'from_name' => defined('FROM_NAME') ? FROM_NAME : 'Não definido'
    ];
}

// Função para enviar email de teste
function sendTestEmailGmail($to_email, $to_name = '') {
    $subject = 'Teste de Email - Paula Lopes Coaching Educativo';
    $message = '
    <html>
    <head>
        <title>Teste de Email</title>
    </head>
    <body>
        <h2>Teste de Email</h2>
        <p>Este é um email de teste do sistema Paula Lopes Coaching Educativo.</p>
        <p><strong>Data:</strong> ' . date('d/m/Y H:i:s') . '</p>
        <p><strong>Para:</strong> ' . $to_name . ' (' . $to_email . ')</p>
        <hr>
        <p><em>Se recebeu este email, a configuração está funcionando corretamente!</em></p>
    </body>
    </html>';
    
    // Tentar primeiro com cURL
    if (function_exists('curl_init')) {
        $result = sendEmailGmail($to_email, $subject, $message, true);
        if ($result) {
            return true;
        }
    }
    
    // Se falhar, tentar com TLS
    return sendEmailSMTPTLS($to_email, $subject, $message, true);
}

// Função para configurar SMTP
function configureSMTP() {
    if (!defined('SMTP_HOST') || !defined('SMTP_PORT') || !defined('FROM_EMAIL')) {
        return false;
    }
    
    // Configurar SMTP
    ini_set('SMTP', SMTP_HOST);
    ini_set('smtp_port', SMTP_PORT);
    ini_set('sendmail_from', FROM_EMAIL);
    
    // Configurações adicionais
    ini_set('mail.add_x_header', 'On');
    ini_set('mail.log', 'email.log');
    
    return true;
}

// Auto-configurar SMTP se as constantes estiverem definidas
if (defined('SMTP_HOST') && defined('SMTP_PORT') && defined('FROM_EMAIL')) {
    configureSMTP();
}
?>


