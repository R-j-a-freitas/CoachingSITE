<?php
// Configuração de Email - Paula Lopes Coaching Educativo
// Este ficheiro contém configurações avançadas para envio de emails

// Configurações SMTP principais
$email_config = [
    'smtp_host' => 'smtp.gmail.com',
    'smtp_port' => 587,
    'smtp_username' => 'coachpaulalopes@gmail.com',
    'smtp_password' => 'sua_senha_aqui', // Substitua pela senha real
    'smtp_secure' => 'tls', // tls ou ssl
    'from_email' => 'coachpaulalopes@gmail.com',
    'from_name' => 'Paula Lopes',
    'reply_to' => 'coachpaulalopes@gmail.com',
    'charset' => 'UTF-8',
    'debug' => false
];

// Configurações alternativas (fallback)
$email_fallback = [
    'smtp_host' => 'smtp.office365.com',
    'smtp_port' => 587,
    'smtp_username' => 'coachpaulalopes@outlook.com',
    'smtp_password' => 'sua_senha_aqui',
    'smtp_secure' => 'tls',
    'from_email' => 'coachpaulalopes@outlook.com',
    'from_name' => 'Paula Lopes',
    'reply_to' => 'coachpaulalopes@outlook.com'
];

// Função para testar configuração de email
function testEmailConfiguration() {
    global $email_config;
    
    echo "<h3>Teste de Configuração de Email</h3>";
    echo "<p><strong>SMTP Host:</strong> " . $email_config['smtp_host'] . "</p>";
    echo "<p><strong>SMTP Port:</strong> " . $email_config['smtp_port'] . "</p>";
    echo "<p><strong>From Email:</strong> " . $email_config['from_email'] . "</p>";
    echo "<p><strong>From Name:</strong> " . $email_config['from_name'] . "</p>";
    
    // Testar se as extensões necessárias estão disponíveis
    $extensions = ['openssl', 'curl', 'mbstring'];
    echo "<h4>Extensões PHP:</h4>";
    foreach ($extensions as $ext) {
        $status = extension_loaded($ext) ? '✅ Disponível' : '❌ Não disponível';
        echo "<p><strong>$ext:</strong> $status</p>";
    }
    
    // Testar conectividade SMTP
    echo "<h4>Teste de Conectividade:</h4>";
    $connection = @fsockopen($email_config['smtp_host'], $email_config['smtp_port'], $errno, $errstr, 10);
    if ($connection) {
        echo "<p>✅ Conexão SMTP estabelecida</p>";
        fclose($connection);
    } else {
        echo "<p>❌ Erro de conexão: $errstr ($errno)</p>";
    }
}

// Função para enviar email de teste
function sendTestEmail($to_email, $to_name = '') {
    global $email_config;
    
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
    
    // Usar a função sendEmail do config.php
    require_once 'config.php';
    return sendEmail($to_email, $subject, $message, true);
}

// Função para configurar SMTP via ini_set
function configureSMTP() {
    global $email_config;
    
    // Configurar SMTP
    ini_set('SMTP', $email_config['smtp_host']);
    ini_set('smtp_port', $email_config['smtp_port']);
    ini_set('sendmail_from', $email_config['from_email']);
    
    // Configurações adicionais
    ini_set('mail.add_x_header', 'On');
    ini_set('mail.log', 'email.log');
    
    return true;
}

// Função para obter configuração atual
function getEmailConfig() {
    global $email_config;
    return $email_config;
}

// Função para atualizar configuração
function updateEmailConfig($new_config) {
    global $email_config;
    $email_config = array_merge($email_config, $new_config);
    return true;
}

// Auto-configurar SMTP se solicitado
if (isset($_GET['configure_smtp'])) {
    configureSMTP();
    echo "<p>✅ SMTP configurado via ini_set</p>";
}

// Testar configuração se solicitado
if (isset($_GET['test_email'])) {
    testEmailConfiguration();
}

// Enviar email de teste se solicitado
if (isset($_POST['send_test_email'])) {
    $to_email = $_POST['test_email'] ?? '';
    $to_name = $_POST['test_name'] ?? '';
    
    if ($to_email) {
        $result = sendTestEmail($to_email, $to_name);
        if ($result) {
            echo "<p>✅ Email de teste enviado com sucesso!</p>";
        } else {
            echo "<p>❌ Erro ao enviar email de teste</p>";
        }
    }
}
?>

