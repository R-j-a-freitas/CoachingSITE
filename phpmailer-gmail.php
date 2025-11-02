<?php
// PHPMailer Gmail - Paula Lopes Coaching Educativo
// Implementação robusta para Gmail usando PHPMailer

// Função para enviar email via Gmail usando PHPMailer
function sendEmailPHPMailer($to, $subject, $message, $isHTML = true) {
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
    
    // Verificar se PHPMailer está disponível
    if (!class_exists('PHPMailer\PHPMailer\PHPMailer')) {
        // Tentar carregar via Composer autoloader
        if (file_exists('vendor/autoload.php')) {
            require_once 'vendor/autoload.php';
        } elseif (file_exists('PHPMailer/src/PHPMailer.php')) {
            // Tentar carregar PHPMailer manualmente
            require_once 'PHPMailer/src/PHPMailer.php';
            require_once 'PHPMailer/src/SMTP.php';
            require_once 'PHPMailer/src/Exception.php';
        } else {
            // Se PHPMailer não estiver disponível, usar implementação alternativa
            return sendEmailGmailAlternative($to, $subject, $message, $isHTML);
        }
    }
    
    try {
        $mail = new PHPMailer\PHPMailer\PHPMailer(true);
        
        // Configurações do servidor
        $mail->isSMTP();
        $mail->Host = $host;
        $mail->SMTPAuth = true;
        $mail->Username = $username;
        $mail->Password = $password;
        $mail->SMTPSecure = PHPMailer\PHPMailer\PHPMailer::ENCRYPTION_STARTTLS;
        $mail->Port = $port;
        
        // Configurações de debug
        $mail->SMTPDebug = 0; // 0 = off, 1 = client messages, 2 = client and server messages
        $mail->Debugoutput = 'error_log';
        
        // Remetente
        $mail->setFrom($from_email, $from_name);
        
        // Destinatário
        $mail->addAddress($to);
        
        // Conteúdo
        $mail->isHTML($isHTML);
        $mail->Subject = $subject;
        $mail->Body = $message;
        
        // Enviar email
        $result = $mail->send();
        
        return $result;
        
    } catch (Exception $e) {
        error_log("Erro PHPMailer: " . $e->getMessage());
        return false;
    }
}

// Função alternativa para Gmail sem PHPMailer
function sendEmailGmailAlternative($to, $subject, $message, $isHTML = true) {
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
    
    // Configurar SMTP via ini_set
    ini_set('SMTP', $host);
    ini_set('smtp_port', $port);
    ini_set('sendmail_from', $from_email);
    
    // Tentar enviar email
    $result = mail($to, $subject, $message, $headers);
    
    return $result;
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
function sendTestEmailPHPMailer($to_email, $to_name = '') {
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
    
    // Tentar primeiro com PHPMailer
    $result = sendEmailPHPMailer($to_email, $subject, $message, true);
    if ($result) {
        return true;
    }
    
    // Se falhar, tentar com método alternativo
    return sendEmailGmailAlternative($to_email, $subject, $message, true);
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
