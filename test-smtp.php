<?php
// Teste SMTP - Paula Lopes Coaching Educativo
// Este ficheiro testa especificamente o SMTP com TLS

echo "<h2>Teste SMTP - Paula Lopes Coaching Educativo</h2>";

// Incluir configurações
require_once 'config.php';
require_once 'smtp-sender.php';

echo "<h3>1. Verificando Configurações SMTP</h3>";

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

if (!defined('SMTP_PASSWORD')) {
    echo "<p>❌ SMTP_PASSWORD não definido</p>";
    $config_ok = false;
} else {
    echo "<p>✅ SMTP_PASSWORD: " . (SMTP_PASSWORD === 'sua_senha_aqui' ? '[NÃO CONFIGURADA]' : '[CONFIGURADA]') . "</p>";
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
    if (function_exists('testSMTPConnection')) {
        $connection = testSMTPConnection();
        if ($connection) {
            echo "<p>✅ Conexão SMTP estabelecida com " . SMTP_HOST . ":" . SMTP_PORT . "</p>";
        } else {
            echo "<p>❌ Erro de conexão SMTP com " . SMTP_HOST . ":" . SMTP_PORT . "</p>";
        }
    } else {
        echo "<p>❌ Função testSMTPConnection não disponível</p>";
    }
} else {
    echo "<p>❌ Configurações incompletas - não é possível testar conectividade</p>";
}

echo "<h3>3. Testando Envio de Email com TLS</h3>";

if ($config_ok) {
    $test_email = FROM_EMAIL; // Usar o email configurado como teste
    $subject = 'Teste SMTP TLS - Paula Lopes';
    $message = 'Este é um teste de envio de email via SMTP com TLS.';
    
    echo "<p>Enviando email de teste para: $test_email</p>";
    
    if (function_exists('sendEmailSMTPTLS')) {
        $result = sendEmailSMTPTLS($test_email, $subject, $message, false);
        if ($result) {
            echo "<p>✅ Email enviado com sucesso via SMTP TLS!</p>";
        } else {
            echo "<p>❌ Erro ao enviar email via SMTP TLS</p>";
        }
    } else {
        echo "<p>❌ Função sendEmailSMTPTLS não disponível</p>";
    }
} else {
    echo "<p>❌ Configurações incompletas - não é possível enviar email</p>";
}

echo "<h3>4. Testando Envio de Email Simples</h3>";

if ($config_ok) {
    $test_email = FROM_EMAIL; // Usar o email configurado como teste
    $subject = 'Teste SMTP Simples - Paula Lopes';
    $message = 'Este é um teste de envio de email via SMTP simples.';
    
    echo "<p>Enviando email de teste para: $test_email</p>";
    
    if (function_exists('sendEmailSMTPSimple')) {
        $result = sendEmailSMTPSimple($test_email, $subject, $message, false);
        if ($result) {
            echo "<p>✅ Email enviado com sucesso via SMTP Simples!</p>";
        } else {
            echo "<p>❌ Erro ao enviar email via SMTP Simples</p>";
        }
    } else {
        echo "<p>❌ Função sendEmailSMTPSimple não disponível</p>";
    }
} else {
    echo "<p>❌ Configurações incompletas - não é possível enviar email</p>";
}

echo "<h3>5. Testando Função Principal sendEmail</h3>";

if ($config_ok) {
    $test_email = FROM_EMAIL; // Usar o email configurado como teste
    $subject = 'Teste Função Principal - Paula Lopes';
    $message = 'Este é um teste da função principal sendEmail.';
    
    echo "<p>Enviando email de teste para: $test_email</p>";
    
    if (function_exists('sendEmail')) {
        $result = sendEmail($test_email, $subject, $message, false);
        if ($result) {
            echo "<p>✅ Email enviado com sucesso via função principal!</p>";
        } else {
            echo "<p>❌ Erro ao enviar email via função principal</p>";
        }
    } else {
        echo "<p>❌ Função sendEmail não disponível</p>";
    }
} else {
    echo "<p>❌ Configurações incompletas - não é possível enviar email</p>";
}

echo "<h3>6. Informações do Sistema</h3>";

echo "<p><strong>PHP Version:</strong> " . phpversion() . "</p>";
echo "<p><strong>SMTP Host:</strong> " . (defined('SMTP_HOST') ? SMTP_HOST : 'Não definido') . "</p>";
echo "<p><strong>SMTP Port:</strong> " . (defined('SMTP_PORT') ? SMTP_PORT : 'Não definido') . "</p>";
echo "<p><strong>From Email:</strong> " . (defined('FROM_EMAIL') ? FROM_EMAIL : 'Não definido') . "</p>";
echo "<p><strong>From Name:</strong> " . (defined('FROM_NAME') ? FROM_NAME : 'Não definido') . "</p>";

echo "<h3>7. Extensões PHP</h3>";

$extensions = ['openssl', 'curl', 'mbstring', 'mail', 'sockets'];
foreach ($extensions as $ext) {
    $status = extension_loaded($ext) ? '✅ Disponível' : '❌ Não disponível';
    echo "<p><strong>$ext:</strong> $status</p>";
}

echo "<h3>8. Configurações PHP</h3>";

echo "<p><strong>SMTP:</strong> " . ini_get('SMTP') . "</p>";
echo "<p><strong>smtp_port:</strong> " . ini_get('smtp_port') . "</p>";
echo "<p><strong>sendmail_from:</strong> " . ini_get('sendmail_from') . "</p>";

echo "<hr>";
echo "<p><em>Teste concluído em " . date('d/m/Y H:i:s') . "</em></p>";
echo "<p><strong>Status:</strong> " . (function_exists('sendEmail') ? '✅ Sistema funcional' : '❌ Sistema com problemas') . "</p>";
?>


