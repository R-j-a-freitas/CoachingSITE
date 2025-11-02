<?php
// Configuração da base de dados
define('DB_HOST', 'localhost');
define('DB_NAME', 'paula_lopes_blog');
define('DB_USER', 'root');
define('DB_PASS', '');

// Configurações do site
define('SITE_URL', 'http://localhost');
define('SITE_NAME', 'Paula Lopes - Coaching Educativo');

// Configurações de email
define('SMTP_HOST', 'smtp.gmail.com');
define('SMTP_PORT', 587);
define('SMTP_USERNAME', 'coachpaulalopes@gmail.com');
define('SMTP_PASSWORD', 'adzt epfe lfjd zhtr'); // App Password do Gmail
define('FROM_EMAIL', 'coachpaulalopes@gmail.com');
define('FROM_NAME', 'Paula Lopes');

// Configurações adicionais de email
define('USE_SMTP', true); // Usar SMTP em vez de mail() nativo
define('SMTP_SECURE', 'tls'); // tls ou ssl
define('SMTP_DEBUG', false); // Ativar debug do SMTP

// Configurações de fallback
define('FALLBACK_EMAIL', 'noreply@paulalopes.com');
define('FALLBACK_NAME', 'Paula Lopes - Sistema');

// Configurações de segurança
define('ADMIN_USERNAME', 'admin');
define('ADMIN_PASSWORD', 'admin123'); // Mude para uma senha segura

// Função para conectar à base de dados
function getDBConnection() {
    try {
        $pdo = new PDO("mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=utf8", DB_USER, DB_PASS);
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        return $pdo;
    } catch(PDOException $e) {
        die("Erro na conexão: " . $e->getMessage());
    }
}

// Função para gerar slug
function generateSlug($title) {
    $slug = strtolower($title);
    $slug = preg_replace('/[^a-z0-9\s-]/', '', $slug);
    $slug = preg_replace('/[\s-]+/', '-', $slug);
    $slug = trim($slug, '-');
    return $slug;
}

// Função para enviar email com múltiplas opções
function sendEmail($to, $subject, $message, $isHTML = true) {
    // Tentar diferentes métodos de envio
    
    // Método 1: PHPMailer Gmail (recomendado para Gmail)
    if (file_exists('phpmailer-gmail.php')) {
        include_once 'phpmailer-gmail.php';
        if (function_exists('sendEmailPHPMailer')) {
            $result = sendEmailPHPMailer($to, $subject, $message, $isHTML);
            if ($result) {
                return true;
            }
        }
    }
    
    // Método 2: SMTP com TLS (recomendado para Gmail)
    if (file_exists('gmail-sender.php')) {
        include_once 'gmail-sender.php';
        if (function_exists('sendEmailSMTPTLS')) {
            $result = sendEmailSMTPTLS($to, $subject, $message, $isHTML);
            if ($result) {
                return true;
            }
        }
    }
    
    // Método 3: SMTP simples (sem TLS)
    if (file_exists('gmail-sender.php')) {
        include_once 'gmail-sender.php';
        if (function_exists('sendEmailSMTPSimple')) {
            $result = sendEmailSMTPSimple($to, $subject, $message, $isHTML);
            if ($result) {
                return true;
            }
        }
    }
    
    // Método 4: SMTP via PHPMailer (se disponível)
    if (file_exists('phpmailer-setup-fixed.php')) {
        include_once 'phpmailer-setup-fixed.php';
        if (function_exists('sendEmailSMTP')) {
            $result = sendEmailSMTP($to, $subject, $message, $isHTML);
            if ($result) {
                return true;
            }
        }
    }
    
    // Método 5: Usar configuração SMTP personalizada
    if (defined('USE_SMTP') && USE_SMTP) {
        return sendEmailViaSMTP($to, $subject, $message, $isHTML);
    }
    
    // Método 6: Usar função mail() nativa (fallback)
    return sendEmailNative($to, $subject, $message, $isHTML);
}

// Função para envio via SMTP personalizado
function sendEmailViaSMTP($to, $subject, $message, $isHTML = true) {
    // Configurar SMTP via ini_set
    ini_set('SMTP', SMTP_HOST);
    ini_set('smtp_port', SMTP_PORT);
    ini_set('sendmail_from', FROM_EMAIL);
    
    $headers = "From: " . FROM_NAME . " <" . FROM_EMAIL . ">\r\n";
    $headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
    $headers .= "X-Mailer: PHP/" . phpversion() . "\r\n";
    
    if ($isHTML) {
        $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
    }
    
    return mail($to, $subject, $message, $headers);
}

// Função para envio nativo (fallback)
function sendEmailNative($to, $subject, $message, $isHTML = true) {
    $headers = "From: " . FROM_NAME . " <" . FROM_EMAIL . ">\r\n";
    $headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
    $headers .= "X-Mailer: PHP/" . phpversion() . "\r\n";
    
    if ($isHTML) {
        $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
    }
    
    return mail($to, $subject, $message, $headers);
}

// Função para verificar se é admin
function isAdmin() {
    return isset($_SESSION['admin_logged_in']) && $_SESSION['admin_logged_in'] === true;
}

// Função para fazer login de admin
function adminLogin($username, $password) {
    if ($username === ADMIN_USERNAME && $password === ADMIN_PASSWORD) {
        $_SESSION['admin_logged_in'] = true;
        return true;
    }
    return false;
}

// Função para logout de admin
function adminLogout() {
    unset($_SESSION['admin_logged_in']);
    session_destroy();
}
?>
