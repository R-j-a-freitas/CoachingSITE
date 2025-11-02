<?php
// Teste simples de email - Paula Lopes Coaching Educativo
// Este ficheiro testa se o sistema de email está funcionando

echo "<h2>Teste de Email - Paula Lopes Coaching Educativo</h2>";

// Incluir configurações
require_once 'config.php';
require_once 'phpmailer-setup-fixed.php';

echo "<h3>1. Verificando Configurações</h3>";

// Verificar se as constantes estão definidas
$config_ok = true;

if (!defined('SMTP_HOST')) {
    echo "<p>❌ SMTP_HOST não definido</p>";
    $config_ok = false;
} else {
    echo "<p>✅ SMTP_HOST: " . SMTP_HOST . "</p>";
}

if (!defined('SMTP_PORT')) {
    echo "<p>❌ SMTP_PORT não definido</p>";
    $config_ok = false;
} else {
    echo "<p>✅ SMTP_PORT: " . SMTP_PORT . "</p>";
}

if (!defined('SMTP_USERNAME')) {
    echo "<p>❌ SMTP_USERNAME não definido</p>";
    $config_ok = false;
} else {
    echo "<p>✅ SMTP_USERNAME: " . SMTP_USERNAME . "</p>";
}

if (!defined('FROM_EMAIL')) {
    echo "<p>❌ FROM_EMAIL não definido</p>";
    $config_ok = false;
} else {
    echo "<p>✅ FROM_EMAIL: " . FROM_EMAIL . "</p>";
}

if (!defined('FROM_NAME')) {
    echo "<p>❌ FROM_NAME não definido</p>";
    $config_ok = false;
} else {
    echo "<p>✅ FROM_NAME: " . FROM_NAME . "</p>";
}

echo "<h3>2. Testando Conectividade SMTP</h3>";

if ($config_ok) {
    $connection = @fsockopen(SMTP_HOST, SMTP_PORT, $errno, $errstr, 10);
    if ($connection) {
        echo "<p>✅ Conexão SMTP estabelecida com " . SMTP_HOST . ":" . SMTP_PORT . "</p>";
        fclose($connection);
    } else {
        echo "<p>❌ Erro de conexão: $errstr ($errno)</p>";
    }
} else {
    echo "<p>❌ Configurações incompletas - não é possível testar conectividade</p>";
}

echo "<h3>3. Testando Envio de Email</h3>";

if ($config_ok) {
    $test_email = FROM_EMAIL; // Usar o email configurado como teste
    $subject = 'Teste de Email - Paula Lopes';
    $message = 'Este é um email de teste do sistema Paula Lopes Coaching Educativo.';
    
    echo "<p>Enviando email de teste para: $test_email</p>";
    
    $result = sendEmail($test_email, $subject, $message, false);
    
    if ($result) {
        echo "<p>✅ Email enviado com sucesso!</p>";
    } else {
        echo "<p>❌ Erro ao enviar email</p>";
    }
} else {
    echo "<p>❌ Configurações incompletas - não é possível enviar email</p>";
}

echo "<h3>4. Informações do Sistema</h3>";

echo "<p><strong>PHP Version:</strong> " . phpversion() . "</p>";
echo "<p><strong>SMTP Host:</strong> " . (defined('SMTP_HOST') ? SMTP_HOST : 'Não definido') . "</p>";
echo "<p><strong>SMTP Port:</strong> " . (defined('SMTP_PORT') ? SMTP_PORT : 'Não definido') . "</p>";
echo "<p><strong>From Email:</strong> " . (defined('FROM_EMAIL') ? FROM_EMAIL : 'Não definido') . "</p>";
echo "<p><strong>From Name:</strong> " . (defined('FROM_NAME') ? FROM_NAME : 'Não definido') . "</p>";

echo "<h3>5. Extensões PHP</h3>";

$extensions = ['openssl', 'curl', 'mbstring', 'mail'];
foreach ($extensions as $ext) {
    $status = extension_loaded($ext) ? '✅ Disponível' : '❌ Não disponível';
    echo "<p><strong>$ext:</strong> $status</p>";
}

echo "<h3>6. Configurações PHP</h3>";

echo "<p><strong>SMTP:</strong> " . ini_get('SMTP') . "</p>";
echo "<p><strong>smtp_port:</strong> " . ini_get('smtp_port') . "</p>";
echo "<p><strong>sendmail_from:</strong> " . ini_get('sendmail_from') . "</p>";

echo "<hr>";
echo "<p><em>Teste concluído em " . date('d/m/Y H:i:s') . "</em></p>";
?>


