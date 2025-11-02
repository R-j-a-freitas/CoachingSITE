<?php
session_start();
require_once 'config.php';
require_once 'smtp-sender.php';

// Verificar se está logado como admin
if (!isAdmin()) {
    header('Location: admin.php');
    exit;
}

$message = '';
$message_type = '';

// Processar envio de email de teste
if ($_POST && isset($_POST['send_test_email'])) {
    $test_email = trim($_POST['test_email']);
    $test_name = trim($_POST['test_name']);
    
    if ($test_email) {
        $result = sendTestEmailSMTP($test_email, $test_name);
        if ($result) {
            $message = 'Email de teste enviado com sucesso!';
            $message_type = 'success';
        } else {
            $message = 'Erro ao enviar email de teste. Verifique as configurações.';
            $message_type = 'error';
        }
    } else {
        $message = 'Por favor, insira um email válido.';
        $message_type = 'error';
    }
}
?>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Teste de Email - Paula Lopes</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="admin-styles.css">
</head>
<body>
    <div class="admin-container">
        <!-- Header -->
        <header class="admin-header">
            <div class="admin-nav">
                <h1>Teste de Email - Paula Lopes</h1>
                <div class="admin-actions">
                    <a href="admin.php" class="btn btn-secondary">Voltar ao Admin</a>
                    <a href="admin.php?logout=1" class="btn btn-outline">Sair</a>
                </div>
            </div>
        </header>

        <!-- Messages -->
        <?php if ($message): ?>
            <div class="message <?= $message_type ?>"><?= $message ?></div>
        <?php endif; ?>

        <div class="admin-section">
            <h2>Configuração de Email</h2>
            
            <!-- Configuração Atual -->
            <div class="email-config-display">
                <h3>Configuração Atual</h3>
                <?php 
                if (function_exists('testSMTPConnection')) {
                    $smtp_ok = testSMTPConnection();
                    if ($smtp_ok) {
                        echo '<p class="success">✅ Conexão SMTP estabelecida com ' . SMTP_HOST . ':' . SMTP_PORT . '</p>';
                    } else {
                        echo '<p class="error">❌ Erro de conexão SMTP com ' . SMTP_HOST . ':' . SMTP_PORT . '</p>';
                    }
                } else {
                    echo '<p class="error">❌ Função testSMTPConnection não disponível</p>';
                }
                ?>
            </div>

            <!-- Teste de Email -->
            <div class="email-test-section">
                <h3>Enviar Email de Teste</h3>
                <form method="POST" class="email-test-form">
                    <div class="form-group">
                        <label for="test_name">Nome (opcional)</label>
                        <input type="text" id="test_name" name="test_name" placeholder="Nome do destinatário">
                    </div>
                    <div class="form-group">
                        <label for="test_email">Email de Teste</label>
                        <input type="email" id="test_email" name="test_email" required placeholder="email@exemplo.com">
                    </div>
                    <button type="submit" name="send_test_email" class="btn btn-primary">Enviar Email de Teste</button>
                </form>
            </div>

            <!-- Instruções -->
            <div class="email-instructions">
                <h3>Instruções de Configuração</h3>
                <div class="instruction-card">
                    <h4>1. Gmail (Recomendado)</h4>
                    <p>Para usar Gmail, precisa de:</p>
                    <ul>
                        <li>Ativar "Acesso de app menos seguro" ou usar "Senha de app"</li>
                        <li>Configurar 2FA (Autenticação de dois fatores)</li>
                        <li>Gerar uma senha de app específica</li>
                    </ul>
                </div>
                
                <div class="instruction-card">
                    <h4>2. Outlook/Hotmail</h4>
                    <p>Para usar Outlook:</p>
                    <ul>
                        <li>SMTP: smtp.office365.com</li>
                        <li>Porta: 587</li>
                        <li>Segurança: TLS</li>
                    </ul>
                </div>
                
                <div class="instruction-card">
                    <h4>3. Outros Provedores</h4>
                    <p>Configurações comuns:</p>
                    <ul>
                        <li><strong>Yahoo:</strong> smtp.mail.yahoo.com:587</li>
                        <li><strong>Outlook:</strong> smtp-mail.outlook.com:587</li>
                        <li><strong>Zoho:</strong> smtp.zoho.com:587</li>
                    </ul>
                </div>
            </div>

            <!-- Troubleshooting -->
            <div class="troubleshooting">
                <h3>Resolução de Problemas</h3>
                <div class="troubleshooting-item">
                    <h4>❌ "Failed to connect to mailserver"</h4>
                    <p><strong>Solução:</strong> Verifique se o servidor SMTP está correto e acessível.</p>
                </div>
                
                <div class="troubleshooting-item">
                    <h4>❌ "Authentication failed"</h4>
                    <p><strong>Solução:</strong> Verifique o nome de utilizador e palavra-passe.</p>
                </div>
                
                <div class="troubleshooting-item">
                    <h4>❌ "Connection refused"</h4>
                    <p><strong>Solução:</strong> Verifique se a porta está correta (587 para TLS, 465 para SSL).</p>
                </div>
            </div>
        </div>
    </div>

    <style>
        .email-config-display,
        .email-test-section,
        .email-instructions,
        .troubleshooting {
            background: var(--soft-cream);
            padding: 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
        }

        .instruction-card,
        .troubleshooting-item {
            background: white;
            padding: 1.5rem;
            border-radius: 10px;
            margin-bottom: 1rem;
            border-left: 4px solid var(--primary-gold);
        }

        .instruction-card h4,
        .troubleshooting-item h4 {
            color: var(--primary-gold);
            margin-bottom: 1rem;
        }

        .instruction-card ul,
        .troubleshooting-item ul {
            margin: 1rem 0;
            padding-left: 2rem;
        }

        .instruction-card li,
        .troubleshooting-item li {
            margin-bottom: 0.5rem;
        }

        .email-test-form {
            max-width: 500px;
        }

        .email-test-form .form-group {
            margin-bottom: 1.5rem;
        }

        .email-test-form label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--text-dark);
        }

        .email-test-form input {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid var(--secondary-gold);
            border-radius: 8px;
            font-size: 1rem;
        }

        .email-test-form input:focus {
            outline: none;
            border-color: var(--primary-gold);
        }
    </style>
</body>
</html>
