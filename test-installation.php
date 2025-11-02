<?php
// Teste de Instalação - Paula Lopes Coaching Educativo
// Este ficheiro testa se tudo está instalado corretamente

echo "<h2>Teste de Instalação - Paula Lopes Coaching Educativo</h2>";

echo "<h3>1. Verificando Composer</h3>";

if (file_exists('composer.json')) {
    echo "<p>✅ composer.json encontrado</p>";
} else {
    echo "<p>❌ composer.json não encontrado</p>";
}

if (file_exists('vendor/autoload.php')) {
    echo "<p>✅ vendor/autoload.php encontrado</p>";
} else {
    echo "<p>❌ vendor/autoload.php não encontrado</p>";
    echo "<p>Execute: composer install</p>";
}

echo "<h3>2. Verificando PHPMailer</h3>";

if (file_exists('vendor/phpmailer/phpmailer/src/PHPMailer.php')) {
    echo "<p>✅ PHPMailer instalado via Composer</p>";
} else {
    echo "<p>❌ PHPMailer não encontrado</p>";
}

// Tentar carregar PHPMailer
if (file_exists('vendor/autoload.php')) {
    require_once 'vendor/autoload.php';
    
    if (class_exists('PHPMailer\PHPMailer\PHPMailer')) {
        echo "<p>✅ PHPMailer carregado com sucesso</p>";
        
        // Verificar versão
        $reflection = new ReflectionClass('PHPMailer\PHPMailer\PHPMailer');
        $version = $reflection->getConstant('VERSION');
        echo "<p>✅ Versão PHPMailer: " . $version . "</p>";
    } else {
        echo "<p>❌ PHPMailer não pôde ser carregado</p>";
    }
} else {
    echo "<p>❌ Autoloader não encontrado</p>";
}

echo "<h3>3. Verificando Configurações</h3>";

require_once 'config.php';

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

echo "<h3>4. Testando Sistema de Email</h3>";

if ($config_ok && class_exists('PHPMailer\PHPMailer\PHPMailer')) {
    echo "<p>✅ Sistema de email pronto para uso!</p>";
    echo "<p>✅ PHPMailer configurado</p>";
    echo "<p>✅ Credenciais Gmail configuradas</p>";
} else {
    echo "<p>❌ Sistema de email não está pronto</p>";
    if (!$config_ok) {
        echo "<p>❌ Configurações incompletas</p>";
    }
    if (!class_exists('PHPMailer\PHPMailer\PHPMailer')) {
        echo "<p>❌ PHPMailer não instalado</p>";
    }
}

echo "<h3>5. Links de Teste</h3>";

echo "<p><strong>Links disponíveis:</strong></p>";
echo "<ul>";
echo "<li><a href='test-phpmailer.php'>Teste PHPMailer Gmail</a></li>";
echo "<li><a href='test-gmail-simple.php'>Teste Gmail Simples</a></li>";
echo "<li><a href='admin.php'>Painel Administrativo</a></li>";
echo "<li><a href='index.html'>Site Principal</a></li>";
echo "</ul>";

echo "<h3>6. Status da Instalação</h3>";

$all_ok = $config_ok && class_exists('PHPMailer\PHPMailer\PHPMailer');

if ($all_ok) {
    echo "<div style='background: #d4edda; padding: 15px; border-radius: 8px; margin: 10px 0;'>";
    echo "<h4>✅ Instalação Completa!</h4>";
    echo "<p>O sistema está pronto para uso.</p>";
    echo "<p>Pode testar o envio de emails e usar o painel administrativo.</p>";
    echo "</div>";
} else {
    echo "<div style='background: #f8d7da; padding: 15px; border-radius: 8px; margin: 10px 0;'>";
    echo "<h4>❌ Instalação Incompleta</h4>";
    echo "<p>Execute: <code>composer install</code> para instalar as dependências.</p>";
    echo "<p>Ou execute: <code>install-all.bat</code> para instalação automática.</p>";
    echo "</div>";
}

echo "<hr>";
echo "<p><em>Teste concluído em " . date('d/m/Y H:i:s') . "</em></p>";
?>


