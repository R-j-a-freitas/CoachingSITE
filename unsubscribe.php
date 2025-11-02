<?php
require_once 'config.php';

$message = '';
$message_type = '';

if ($_GET && isset($_GET['email'])) {
    $email = trim($_GET['email']);
    
    if (filter_var($email, FILTER_VALIDATE_EMAIL)) {
        try {
            $pdo = getDBConnection();
            $stmt = $pdo->prepare("UPDATE newsletter_subscribers SET status = 'unsubscribed' WHERE email = ?");
            $stmt->execute([$email]);
            
            if ($stmt->rowCount() > 0) {
                $message = 'Subscrição cancelada com sucesso.';
                $message_type = 'success';
            } else {
                $message = 'Email não encontrado na nossa base de dados.';
                $message_type = 'error';
            }
        } catch(PDOException $e) {
            $message = 'Erro ao processar o pedido. Tente novamente.';
            $message_type = 'error';
        }
    } else {
        $message = 'Email inválido.';
        $message_type = 'error';
    }
}
?>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cancelar Subscrição - Paula Lopes</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="blog-styles.css">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Open+Sans:wght@300;400;600&display=swap" rel="stylesheet">
</head>
<body>
    <!-- Header -->
    <header class="header">
        <nav class="nav">
            <div class="nav-container">
                <div class="logo">
                    <h1><a href="index.html">Paula Lopes</a></h1>
                    <p>Coach Educativo | Infantil | Parental</p>
                </div>
            </div>
        </nav>
    </header>

    <!-- Unsubscribe Content -->
    <section class="unsubscribe-content">
        <div class="container">
            <div class="unsubscribe-container">
                <h1>Cancelar Subscrição da Newsletter</h1>
                
                <?php if ($message): ?>
                    <div class="message <?= $message_type ?>"><?= $message ?></div>
                <?php endif; ?>
                
                <?php if (!$message || $message_type === 'error'): ?>
                    <p>Para cancelar a sua subscrição da nossa newsletter, clique no link que recebeu por email ou introduza o seu endereço de email abaixo:</p>
                    
                    <form method="GET" class="unsubscribe-form">
                        <div class="form-group">
                            <label for="email">Email</label>
                            <input type="email" id="email" name="email" required>
                        </div>
                        <button type="submit" class="btn btn-primary">Cancelar Subscrição</button>
                    </form>
                <?php endif; ?>
                
                <div class="unsubscribe-info">
                    <p>Se mudou de ideias, pode sempre voltar a subscrever a nossa newsletter através do nosso <a href="blog.php">blog</a>.</p>
                    <p><a href="index.html">← Voltar ao site</a></p>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-info">
                    <h3>Paula Lopes</h3>
                    <p>Coach Educativo | Infantil | Parental</p>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2024 Paula Lopes – Todos os direitos reservados.</p>
            </div>
        </div>
    </footer>
</body>
</html>
