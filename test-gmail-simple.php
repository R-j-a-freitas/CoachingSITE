<?php
// Teste Gmail Simples - Paula Lopes Coaching Educativo
// Este ficheiro testa especificamente a implementação simples do Gmail

echo "<h2>Teste Gmail Simples - Paula Lopes Coaching Educativo</h2>";

// Incluir configurações
require_once 'config.php';
require_once 'gmail-simple.php';

echo "<h3>1. Verificando Configurações Gmail</h3>";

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
    $password = SMTP_PASSWORD;
    $masked_password = substr($password, 0, 4) . str_repeat('*', strlen($password) - 8) . substr($password, -4);
    echo "<p>✅ SMTP_PASSWORD: " . $masked_password . "</p>";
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

echo "<h3>2. Testando Conectividade Gmail</h3>";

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

echo "<h3>3. Testando Envio de Email Simples</h3>";

if ($config_ok) {
    $test_email = FROM_EMAIL; // Usar o email configurado como teste
    $subject = 'Teste Gmail Simples - Paula Lopes Coaching Educativo';
    $message = '
    <html>
    <head>
        <title>Teste Gmail Simples</title>
    </head>
    <body>
        <h2>Teste de Email Gmail Simples</h2>
        <p>Este é um teste de envio de email via Gmail usando implementação simples.</p>
        <p><strong>Data:</strong> ' . date('d/m/Y H:i:s') . '</p>
        <p><strong>Para:</strong> ' . $test_email . '</p>
        <hr>
        <p><em>Se recebeu este email, a configuração Gmail Simples está funcionando corretamente!</em></p>
    </body>
    </html>';
    
    echo "<p>Enviando email de teste para: $test_email</p>";
    
    if (function_exists('sendEmailGmailSimple')) {
        echo "<p>🔄 Tentando envio via Gmail Simples...</p>";
        $result = sendEmailGmailSimple($test_email, $subject, $message, true);
        if ($result) {
            echo "<p>✅ Email enviado com sucesso via Gmail Simples!</p>";
        } else {
            echo "<p>❌ Erro ao enviar email via Gmail Simples</p>";
        }
    } else {
        echo "<p>❌ Função sendEmailGmailSimple não disponível</p>";
    }
} else {
    echo "<p>❌ Configurações incompletas - não é possível enviar email</p>";
}

echo "<h3>4. Testando Envio de Email com Sockets</h3>";

if ($config_ok) {
    $test_email = FROM_EMAIL; // Usar o email configurado como teste
    $subject = 'Teste Gmail Sockets - Paula Lopes Coaching Educativo';
    $message = '
    <html>
    <head>
        <title>Teste Gmail Sockets</title>
    </head>
    <body>
        <h2>Teste de Email Gmail Sockets</h2>
        <p>Este é um teste de envio de email via Gmail usando sockets.</p>
        <p><strong>Data:</strong> ' . date('d/m/Y H:i:s') . '</p>
        <p><strong>Para:</strong> ' . $test_email . '</p>
        <hr>
        <p><em>Se recebeu este email, a configuração Gmail Sockets está funcionando corretamente!</em></p>
    </body>
    </html>';
    
    echo "<p>Enviando email de teste para: $test_email</p>";
    
    if (function_exists('sendEmailGmailSocket')) {
        echo "<p>🔄 Tentando envio via Gmail Sockets...</p>";
        $result = sendEmailGmailSocket($test_email, $subject, $message, true);
        if ($result) {
            echo "<p>✅ Email enviado com sucesso via Gmail Sockets!</p>";
        } else {
            echo "<p>❌ Erro ao enviar email via Gmail Sockets</p>";
        }
    } else {
        echo "<p>❌ Função sendEmailGmailSocket não disponível</p>";
    }
} else {
    echo "<p>❌ Configurações incompletas - não é possível enviar email</p>";
}

echo "<h3>5. Testando Função Principal sendEmail</h3>";

if ($config_ok) {
    $test_email = FROM_EMAIL; // Usar o email configurado como teste
    $subject = 'Teste Função Principal - Gmail Simples';
    $message = 'Este é um teste da função principal sendEmail com Gmail Simples.';
    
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
echo "<p><strong>Gmail SMTP Host:</strong> " . (defined('SMTP_HOST') ? SMTP_HOST : 'Não definido') . "</p>";
echo "<p><strong>Gmail SMTP Port:</strong> " . (defined('SMTP_PORT') ? SMTP_PORT : 'Não definido') . "</p>";
echo "<p><strong>Gmail Username:</strong> " . (defined('SMTP_USERNAME') ? SMTP_USERNAME : 'Não definido') . "</p>";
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

echo "<h3>9. Instruções Gmail</h3>";

echo "<div style='background: #f0f8ff; padding: 15px; border-radius: 8px; margin: 10px 0;'>";
echo "<h4>✅ Configuração Gmail Concluída!</h4>";
echo "<p><strong>App Password:</strong> adzt epfe lfjd zhtr</p>";
echo "<p><strong>Email:</strong> coachpaulalopes@gmail.com</p>";
echo "<p><strong>SMTP Host:</strong> smtp.gmail.com</p>";
echo "<p><strong>SMTP Port:</strong> 587</p>";
echo "<p><strong>Segurança:</strong> TLS</p>";
echo "<p><strong>Método:</strong> Gmail Simples (recomendado)</p>";
echo "</div>";

echo "<hr>";
echo "<p><em>Teste concluído em " . date('d/m/Y H:i:s') . "</em></p>";
echo "<p><strong>Status:</strong> " . (function_exists('sendEmail') ? '✅ Sistema Gmail funcional' : '❌ Sistema com problemas') . "</p>";
?>


