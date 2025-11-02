<?php
// Configuração do PHPMailer para envio de emails
// Este ficheiro deve ser incluído antes de usar as funções de email

// Importar PHPMailer se estiver disponível
if (class_exists('PHPMailer\PHPMailer\PHPMailer')) {
    use PHPMailer\PHPMailer\PHPMailer;
    use PHPMailer\PHPMailer\SMTP;
    use PHPMailer\PHPMailer\Exception;
}

// Verificar se PHPMailer está disponível
if (!class_exists('PHPMailer\PHPMailer\PHPMailer')) {
    // Se PHPMailer não estiver instalado, usar função de fallback
    function sendEmailSMTP($to, $subject, $message, $isHTML = true) {
        // Usar a função mail() nativa como fallback
        $headers = "From: " . FROM_NAME . " <" . FROM_EMAIL . ">\r\n";
        $headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
        $headers .= "X-Mailer: PHP/" . phpversion() . "\r\n";
        
        if ($isHTML) {
            $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
        }
        
        return mail($to, $subject, $message, $headers);
    }
} else {
    // Usar PHPMailer se estiver disponível
    
    function sendEmailSMTP($to, $subject, $message, $isHTML = true) {
        $mail = new PHPMailer(true);
        
        try {
            // Configurações do servidor
            $mail->isSMTP();
            $mail->Host = SMTP_HOST;
            $mail->SMTPAuth = true;
            $mail->Username = SMTP_USERNAME;
            $mail->Password = SMTP_PASSWORD;
            $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
            $mail->Port = SMTP_PORT;
            
            // Remetente
            $mail->setFrom(FROM_EMAIL, FROM_NAME);
            
            // Destinatário
            $mail->addAddress($to);
            
            // Conteúdo
            $mail->isHTML($isHTML);
            $mail->Subject = $subject;
            $mail->Body = $message;
            
            // Enviar
            return $mail->send();
            
        } catch (Exception $e) {
            error_log("Erro ao enviar email: " . $mail->ErrorInfo);
            return false;
        }
    }
}
?>
