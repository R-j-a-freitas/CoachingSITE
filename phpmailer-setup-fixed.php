<?php
// Configuração do PHPMailer para envio de emails - Versão Corrigida
// Este ficheiro deve ser incluído antes de usar as funções de email

// Função para enviar email via SMTP (versão simplificada) - apenas se não existir
if (!function_exists('sendEmailSMTP')) {
    function sendEmailSMTP($to, $subject, $message, $isHTML = true) {
    // Verificar se as constantes estão definidas
    if (!defined('SMTP_HOST') || !defined('SMTP_PORT') || !defined('SMTP_USERNAME') || !defined('SMTP_PASSWORD')) {
        // Usar função mail() nativa como fallback
        return sendEmailNative($to, $subject, $message, $isHTML);
    }
    
    // Configurar SMTP via ini_set
    ini_set('SMTP', SMTP_HOST);
    ini_set('smtp_port', SMTP_PORT);
    ini_set('sendmail_from', FROM_EMAIL);
    
    // Preparar headers
    $headers = "From: " . FROM_NAME . " <" . FROM_EMAIL . ">\r\n";
    $headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
    $headers .= "X-Mailer: PHP/" . phpversion() . "\r\n";
    
    if ($isHTML) {
        $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
    }
    
    // Tentar enviar email
    $result = mail($to, $subject, $message, $headers);
    
    // Se falhar, tentar método alternativo
    if (!$result) {
        return sendEmailNative($to, $subject, $message, $isHTML);
    }
    
    return $result;
    }
}

// Função para envio nativo (fallback) - apenas se não existir
if (!function_exists('sendEmailNative')) {
    function sendEmailNative($to, $subject, $message, $isHTML = true) {
        $headers = "From: " . FROM_NAME . " <" . FROM_EMAIL . ">\r\n";
        $headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
        $headers .= "X-Mailer: PHP/" . phpversion() . "\r\n";
        
        if ($isHTML) {
            $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
        }
        
        return mail($to, $subject, $message, $headers);
    }
}

// Função para testar configuração SMTP - apenas se não existir
if (!function_exists('testSMTPConfiguration')) {
    function testSMTPConfiguration() {
    if (!defined('SMTP_HOST') || !defined('SMTP_PORT')) {
        return false;
    }
    
    // Testar conectividade
    $connection = @fsockopen(SMTP_HOST, SMTP_PORT, $errno, $errstr, 10);
    if ($connection) {
        fclose($connection);
        return true;
    }
    
    return false;
    }
}

// Função para obter informações de configuração - apenas se não existir
if (!function_exists('getSMTPInfo')) {
    function getSMTPInfo() {
    return [
        'smtp_host' => defined('SMTP_HOST') ? SMTP_HOST : 'Não definido',
        'smtp_port' => defined('SMTP_PORT') ? SMTP_PORT : 'Não definido',
        'smtp_username' => defined('SMTP_USERNAME') ? SMTP_USERNAME : 'Não definido',
        'from_email' => defined('FROM_EMAIL') ? FROM_EMAIL : 'Não definido',
        'from_name' => defined('FROM_NAME') ? FROM_NAME : 'Não definido'
    ];
    }
}

// Função para enviar email de teste - apenas se não existir
if (!function_exists('sendTestEmail')) {
    function sendTestEmail($to_email, $to_name = '') {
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
    
    return sendEmailSMTP($to_email, $subject, $message, true);
    }
}

// Função para configurar SMTP via ini_set - apenas se não existir
if (!function_exists('configureSMTP')) {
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
}

// Auto-configurar SMTP se as constantes estiverem definidas
if (defined('SMTP_HOST') && defined('SMTP_PORT') && defined('FROM_EMAIL')) {
    configureSMTP();
}
?>
