# Paula Lopes - Configurar Gmail Automaticamente
# Script PowerShell para configuração automática do Gmail

param(
    [string]$Email = "",
    [string]$Password = "",
    [switch]$TestEmail = $false,
    [switch]$OpenAdmin = $false
)

# Configurações
$GmailEmail = $Email
$GmailPassword = $Password

# Função para mostrar progresso
function Write-Progress-Step {
    param([string]$Message, [string]$Status = "Info")
    
    $color = switch ($Status) {
        "Success" { "Green" }
        "Error" { "Red" }
        "Warning" { "Yellow" }
        default { "White" }
    }
    
    Write-Host $Message -ForegroundColor $color
}

# Função para obter credenciais se não fornecidas
function Get-GmailCredentials {
    if ([string]::IsNullOrEmpty($GmailEmail)) {
        $GmailEmail = Read-Host "Email do Gmail"
    }
    
    if ([string]::IsNullOrEmpty($GmailPassword)) {
        $GmailPassword = Read-Host "Senha de App do Gmail" -AsSecureString
        $GmailPassword = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($GmailPassword))
    }
    
    return @{
        Email = $GmailEmail
        Password = $GmailPassword
    }
}

# Função para criar ficheiro config.php
function Create-ConfigPHP {
    param([string]$Email, [string]$Password)
    
    $configContent = @"
<?php
session_start();
require_once 'config.php';

// Configurações de email
define('SMTP_HOST', 'smtp.gmail.com');
define('SMTP_PORT', 587);
define('SMTP_USERNAME', '$Email');
define('SMTP_PASSWORD', '$Password');
define('FROM_EMAIL', '$Email');
define('FROM_NAME', 'Paula Lopes');

// Configurações adicionais de email
define('USE_SMTP', true);
define('SMTP_SECURE', 'tls');
define('SMTP_DEBUG', false);

// Configurações de fallback
define('FALLBACK_EMAIL', '$Email');
define('FALLBACK_NAME', 'Paula Lopes - Sistema');

// Configurações de segurança
define('ADMIN_USERNAME', 'admin');
define('ADMIN_PASSWORD', 'admin123');

// Função para conectar à base de dados
function getDBConnection() {
    try {
        `$pdo = new PDO("mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=utf8", DB_USER, DB_PASS);
        `$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        return `$pdo;
    } catch(PDOException `$e) {
        die("Erro na conexão: " . `$e->getMessage());
    }
}

// Função para gerar slug
function generateSlug(`$title) {
    `$slug = strtolower(`$title);
    `$slug = preg_replace('/[^a-z0-9\s-]/', '', `$slug);
    `$slug = preg_replace('/[\s-]+/', '-', `$slug);
    `$slug = trim(`$slug, '-');
    return `$slug;
}

// Função para enviar email com múltiplas opções
function sendEmail(`$to, `$subject, `$message, `$isHTML = true) {
    // Tentar diferentes métodos de envio
    
    // Método 1: SMTP via PHPMailer (se disponível)
    if (file_exists('phpmailer-setup.php')) {
        include_once 'phpmailer-setup.php';
        if (function_exists('sendEmailSMTP')) {
            `$result = sendEmailSMTP(`$to, `$subject, `$message, `$isHTML);
            if (`$result) {
                return true;
            }
        }
    }
    
    // Método 2: Usar configuração SMTP personalizada
    if (defined('USE_SMTP') && USE_SMTP) {
        return sendEmailViaSMTP(`$to, `$subject, `$message, `$isHTML);
    }
    
    // Método 3: Usar função mail() nativa (fallback)
    return sendEmailNative(`$to, `$subject, `$message, `$isHTML);
}

// Função para envio via SMTP personalizado
function sendEmailViaSMTP(`$to, `$subject, `$message, `$isHTML = true) {
    // Configurar SMTP via ini_set
    ini_set('SMTP', SMTP_HOST);
    ini_set('smtp_port', SMTP_PORT);
    ini_set('sendmail_from', FROM_EMAIL);
    
    `$headers = "From: " . FROM_NAME . " <" . FROM_EMAIL . ">\r\n";
    `$headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
    `$headers .= "X-Mailer: PHP/" . phpversion() . "\r\n";
    
    if (`$isHTML) {
        `$headers .= "Content-Type: text/html; charset=UTF-8\r\n";
    }
    
    return mail(`$to, `$subject, `$message, `$headers);
}

// Função para envio nativo (fallback)
function sendEmailNative(`$to, `$subject, `$message, `$isHTML = true) {
    `$headers = "From: " . FROM_NAME . " <" . FROM_EMAIL . ">\r\n";
    `$headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
    `$headers .= "X-Mailer: PHP/" . phpversion() . "\r\n";
    
    if (`$isHTML) {
        `$headers .= "Content-Type: text/html; charset=UTF-8\r\n";
    }
    
    return mail(`$to, `$subject, `$message, `$headers);
}

// Função para verificar se é admin
function isAdmin() {
    return isset(`$_SESSION['admin_logged_in']) && `$_SESSION['admin_logged_in'] === true;
}

// Função para fazer login de admin
function adminLogin(`$username, `$password) {
    if (`$username === ADMIN_USERNAME && `$password === ADMIN_PASSWORD) {
        `$_SESSION['admin_logged_in'] = true;
        return true;
    }
    return false;
}

// Função para logout de admin
function adminLogout() {
    unset(`$_SESSION['admin_logged_in']);
    session_destroy();
}
?>
"@
    
    $configContent | Out-File -FilePath "config-gmail.php" -Encoding UTF8
    Write-Progress-Step "✅ config-gmail.php criado" "Success"
}

# Função para criar ficheiro email-config.php
function Create-EmailConfigPHP {
    param([string]$Email, [string]$Password)
    
    $emailConfigContent = @"
<?php
// Configuração de Email - Paula Lopes Coaching Educativo
// Este ficheiro contém configurações avançadas para envio de emails

// Configurações SMTP principais
`$email_config = [
    'smtp_host' => 'smtp.gmail.com',
    'smtp_port' => 587,
    'smtp_username' => '$Email',
    'smtp_password' => '$Password',
    'smtp_secure' => 'tls',
    'from_email' => '$Email',
    'from_name' => 'Paula Lopes',
    'reply_to' => '$Email',
    'charset' => 'UTF-8',
    'debug' => false
];

// Configurações alternativas (fallback)
`$email_fallback = [
    'smtp_host' => 'smtp.office365.com',
    'smtp_port' => 587,
    'smtp_username' => '$Email',
    'smtp_password' => '$Password',
    'smtp_secure' => 'tls',
    'from_email' => '$Email',
    'from_name' => 'Paula Lopes',
    'reply_to' => '$Email'
];

// Função para testar configuração de email
function testEmailConfiguration() {
    global `$email_config;
    
    echo "<h3>Teste de Configuração de Email</h3>";
    echo "<p><strong>SMTP Host:</strong> " . `$email_config['smtp_host'] . "</p>";
    echo "<p><strong>SMTP Port:</strong> " . `$email_config['smtp_port'] . "</p>";
    echo "<p><strong>From Email:</strong> " . `$email_config['from_email'] . "</p>";
    echo "<p><strong>From Name:</strong> " . `$email_config['from_name'] . "</p>";
    
    // Testar se as extensões necessárias estão disponíveis
    `$extensions = ['openssl', 'curl', 'mbstring'];
    echo "<h4>Extensões PHP:</h4>";
    foreach (`$extensions as `$ext) {
        `$status = extension_loaded(`$ext) ? '✅ Disponível' : '❌ Não disponível';
        echo "<p><strong>`$ext:</strong> `$status</p>";
    }
    
    // Testar conectividade SMTP
    echo "<h4>Teste de Conectividade:</h4>";
    `$connection = @fsockopen(`$email_config['smtp_host'], `$email_config['smtp_port'], `$errno, `$errstr, 10);
    if (`$connection) {
        echo "<p>✅ Conexão SMTP estabelecida</p>";
        fclose(`$connection);
    } else {
        echo "<p>❌ Erro de conexão: `$errstr (`$errno)</p>";
    }
}

// Função para enviar email de teste
function sendTestEmail(`$to_email, `$to_name = '') {
    global `$email_config;
    
    `$subject = 'Teste de Email - Paula Lopes Coaching Educativo';
    `$message = '
    <html>
    <head>
        <title>Teste de Email</title>
    </head>
    <body>
        <h2>Teste de Email</h2>
        <p>Este é um email de teste do sistema Paula Lopes Coaching Educativo.</p>
        <p><strong>Data:</strong> ' . date('d/m/Y H:i:s') . '</p>
        <p><strong>Para:</strong> ' . `$to_name . ' (' . `$to_email . ')</p>
        <hr>
        <p><em>Se recebeu este email, a configuração está funcionando corretamente!</em></p>
    </body>
    </html>';
    
    // Usar a função sendEmail do config.php
    require_once 'config.php';
    return sendEmail(`$to_email, `$subject, `$message, true);
}

// Função para configurar SMTP via ini_set
function configureSMTP() {
    global `$email_config;
    
    // Configurar SMTP
    ini_set('SMTP', `$email_config['smtp_host']);
    ini_set('smtp_port', `$email_config['smtp_port']);
    ini_set('sendmail_from', `$email_config['from_email']);
    
    // Configurações adicionais
    ini_set('mail.add_x_header', 'On');
    ini_set('mail.log', 'email.log');
    
    return true;
}

// Função para obter configuração atual
function getEmailConfig() {
    global `$email_config;
    return `$email_config;
}

// Função para atualizar configuração
function updateEmailConfig(`$new_config) {
    global `$email_config;
    `$email_config = array_merge(`$email_config, `$new_config);
    return true;
}

// Auto-configurar SMTP se solicitado
if (isset(`$_GET['configure_smtp'])) {
    configureSMTP();
    echo "<p>✅ SMTP configurado via ini_set</p>";
}

// Testar configuração se solicitado
if (isset(`$_GET['test_email'])) {
    testEmailConfiguration();
}

// Enviar email de teste se solicitado
if (isset(`$_POST['send_test_email'])) {
    `$to_email = `$_POST['test_email'] ?? '';
    `$to_name = `$_POST['test_name'] ?? '';
    
    if (`$to_email) {
        `$result = sendTestEmail(`$to_email, `$to_name);
        if (`$result) {
            echo "<p>✅ Email de teste enviado com sucesso!</p>";
        } else {
            echo "<p>❌ Erro ao enviar email de teste</p>";
        }
    }
}
?>
"@
    
    $emailConfigContent | Out-File -FilePath "email-config-gmail.php" -Encoding UTF8
    Write-Progress-Step "✅ email-config-gmail.php criado" "Success"
}

# Função para testar envio de email
function Test-EmailSending {
    param([string]$Email)
    
    Write-Progress-Step "Testando envio de email..." "Info"
    
    $testScript = @"
<?php
echo "Testando envio de email..." . PHP_EOL;
`$to = '$Email';
`$subject = 'Teste de Email - Paula Lopes';
`$message = 'Este é um email de teste do sistema Paula Lopes Coaching Educativo.';
`$headers = 'From: $Email';

if (mail(`$to, `$subject, `$message, `$headers)) {
    echo '✅ Email enviado com sucesso!' . PHP_EOL;
} else {
    echo '❌ Erro ao enviar email' . PHP_EOL;
}
?>
"@
    
    $testScript | Out-File -FilePath "test-gmail.php" -Encoding UTF8
    
    try {
        $result = php test-gmail.php
        Write-Host $result
        Remove-Item "test-gmail.php" -Force
    } catch {
        Write-Progress-Step "❌ Erro ao testar email: $($_.Exception.Message)" "Error"
    }
}

# Script principal
Write-Host ""
Write-Host "========================================" -ForegroundColor Yellow
Write-Host "    PAULA LOPES - CONFIGURAR GMAIL" -ForegroundColor Yellow
Write-Host "    Sistema de Blog e Newsletter" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""

Write-Progress-Step "IMPORTANTE: Para usar Gmail, precisa de:" "Warning"
Write-Progress-Step "1. Ativar autenticação de dois fatores (2FA)" "Info"
Write-Progress-Step "2. Gerar uma senha de app específica" "Info"
Write-Progress-Step "3. Usar a senha de app (não a senha normal)" "Info"
Write-Host ""

# Obter credenciais
$credentials = Get-GmailCredentials

if ([string]::IsNullOrEmpty($credentials.Email) -or [string]::IsNullOrEmpty($credentials.Password)) {
    Write-Progress-Step "❌ Credenciais não fornecidas!" "Error"
    exit 1
}

Write-Progress-Step "Configurando ficheiros..." "Info"

# Criar ficheiros de configuração
Create-ConfigPHP -Email $credentials.Email -Password $credentials.Password
Create-EmailConfigPHP -Email $credentials.Email -Password $credentials.Password

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "    CONFIGURAÇÃO CONCLUÍDA!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Progress-Step "Ficheiros criados:" "Info"
Write-Progress-Step "✅ config-gmail.php" "Success"
Write-Progress-Step "✅ email-config-gmail.php" "Success"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    PRÓXIMOS PASSOS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Progress-Step "1. Copiar config-gmail.php para config.php:" "Info"
Write-Host "   Copy-Item config-gmail.php config.php" -ForegroundColor White

Write-Progress-Step "2. Testar envio de email:" "Info"
if ($TestEmail) {
    Test-EmailSending -Email $credentials.Email
}

Write-Progress-Step "3. Acessar painel administrativo:" "Info"
Write-Host "   http://localhost:8000/admin.php" -ForegroundColor White

Write-Progress-Step "4. Ir para 'Teste de Email' e enviar email de teste" "Info"

Write-Host ""
Write-Host "========================================" -ForegroundColor Yellow
Write-Host "    INSTRUÇÕES IMPORTANTES" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""

Write-Progress-Step "Para usar Gmail, certifique-se de:" "Info"
Write-Progress-Step "✅ Ativar autenticação de dois fatores (2FA)" "Success"
Write-Progress-Step "✅ Gerar uma senha de app específica" "Success"
Write-Progress-Step "✅ Usar a senha de app (não a senha normal)" "Success"
Write-Progress-Step "✅ Permitir acesso de apps menos seguros" "Success"

# Perguntar se quer copiar o ficheiro
$copyConfig = Read-Host "Deseja copiar config-gmail.php para config.php agora? (s/n)"
if ($copyConfig -eq "s" -or $copyConfig -eq "S") {
    Copy-Item "config-gmail.php" "config.php" -Force
    Write-Progress-Step "✅ config.php atualizado com credenciais do Gmail" "Success"
}

# Perguntar se quer testar email
$testEmail = Read-Host "Deseja testar o envio de email agora? (s/n)"
if ($testEmail -eq "s" -or $testEmail -eq "S") {
    Test-EmailSending -Email $credentials.Email
}

# Perguntar se quer abrir admin
$openAdmin = Read-Host "Deseja abrir o painel administrativo? (s/n)"
if ($openAdmin -eq "s" -or $openAdmin -eq "S" -or $OpenAdmin) {
    Start-Process "http://localhost:8000/admin.php"
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "    CONFIGURAÇÃO GMAIL CONCLUÍDA!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Progress-Step "Obrigado por usar o sistema Paula Lopes!" "Success"


