<?php
// Teste de funções - Paula Lopes Coaching Educativo
// Este ficheiro testa se não há conflitos de funções

echo "<h2>Teste de Funções - Paula Lopes Coaching Educativo</h2>";

// Incluir configurações
require_once 'config.php';
require_once 'phpmailer-setup-fixed.php';

echo "<h3>1. Verificando Funções</h3>";

// Verificar se as funções estão definidas
$functions = [
    'sendEmail',
    'sendEmailSMTP', 
    'sendEmailNative',
    'testSMTPConfiguration',
    'getSMTPInfo',
    'sendTestEmail',
    'configureSMTP'
];

foreach ($functions as $func) {
    if (function_exists($func)) {
        echo "<p>✅ $func - Disponível</p>";
    } else {
        echo "<p>❌ $func - Não disponível</p>";
    }
}

echo "<h3>2. Verificando Configurações</h3>";

// Verificar se as constantes estão definidas
$constants = [
    'SMTP_HOST',
    'SMTP_PORT', 
    'SMTP_USERNAME',
    'SMTP_PASSWORD',
    'FROM_EMAIL',
    'FROM_NAME'
];

foreach ($constants as $const) {
    if (defined($const)) {
        echo "<p>✅ $const - " . constant($const) . "</p>";
    } else {
        echo "<p>❌ $const - Não definido</p>";
    }
}

echo "<h3>3. Testando Conectividade</h3>";

if (function_exists('testSMTPConfiguration')) {
    $result = testSMTPConfiguration();
    if ($result) {
        echo "<p>✅ Conexão SMTP estabelecida</p>";
    } else {
        echo "<p>❌ Erro de conexão SMTP</p>";
    }
} else {
    echo "<p>❌ Função testSMTPConfiguration não disponível</p>";
}

echo "<h3>4. Informações do Sistema</h3>";

if (function_exists('getSMTPInfo')) {
    $info = getSMTPInfo();
    echo "<p><strong>Informações SMTP:</strong></p>";
    foreach ($info as $key => $value) {
        echo "<p>$key: $value</p>";
    }
} else {
    echo "<p>❌ Função getSMTPInfo não disponível</p>";
}

echo "<h3>5. Teste de Envio de Email</h3>";

if (defined('FROM_EMAIL') && function_exists('sendEmail')) {
    $test_email = FROM_EMAIL;
    $subject = 'Teste de Funções - Paula Lopes';
    $message = 'Este é um teste de envio de email.';
    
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

echo "<hr>";
echo "<p><em>Teste concluído em " . date('d/m/Y H:i:s') . "</em></p>";
echo "<p><strong>Status:</strong> " . (function_exists('sendEmail') ? '✅ Sistema funcional' : '❌ Sistema com problemas') . "</p>";
?>


