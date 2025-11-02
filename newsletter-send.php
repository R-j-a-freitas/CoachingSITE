<?php
// Script para envio automático de newsletter
// Este script pode ser executado via cron job ou manualmente

require_once 'config.php';

// Conectar à base de dados
$pdo = getDBConnection();

// Função para enviar newsletter quando um novo artigo é publicado
function sendNewsletterForNewArticle($article_id) {
    global $pdo;
    
    try {
        // Obter o artigo
        $stmt = $pdo->prepare("SELECT * FROM blog_articles WHERE id = ? AND status = 'published'");
        $stmt->execute([$article_id]);
        $article = $stmt->fetch(PDO::FETCH_ASSOC);
        
        if (!$article) {
            return false;
        }
        
        // Obter subscritores ativos
        $stmt = $pdo->prepare("SELECT * FROM newsletter_subscribers WHERE status = 'active'");
        $stmt->execute();
        $subscribers = $stmt->fetchAll(PDO::FETCH_ASSOC);
        
        if (empty($subscribers)) {
            return false;
        }
        
        // Preparar conteúdo do email
        $subject = "Novo artigo: " . $article['title'];
        $content = "
        <html>
        <head>
            <style>
                body { font-family: Arial, sans-serif; line-height: 1.6; color: #333; }
                .header { background: #D4AF37; color: white; padding: 2rem; text-align: center; }
                .content { padding: 2rem; }
                .article-title { color: #D4AF37; font-size: 1.5rem; margin-bottom: 1rem; }
                .article-excerpt { background: #F4E4BC; padding: 1rem; border-radius: 8px; margin: 1rem 0; font-style: italic; }
                .footer { background: #f8f9fa; padding: 1rem; text-align: center; font-size: 0.9rem; color: #666; }
                .btn { display: inline-block; background: #D4AF37; color: white; padding: 1rem 2rem; text-decoration: none; border-radius: 8px; margin: 1rem 0; }
            </style>
        </head>
        <body>
            <div class='header'>
                <h1>Paula Lopes - Coaching Educativo</h1>
            </div>
            <div class='content'>
                <h2 class='article-title'>" . htmlspecialchars($article['title']) . "</h2>
                " . ($article['excerpt'] ? "<div class='article-excerpt'>" . htmlspecialchars($article['excerpt']) . "</div>" : "") . "
                <p>Olá!</p>
                <p>Temos um novo artigo no nosso blog que gostaríamos de partilhar consigo.</p>
                <p><a href='" . SITE_URL . "/article.php?slug=" . $article['slug'] . "' class='btn'>Ler Artigo Completo</a></p>
                <p>Obrigada pela sua atenção!</p>
                <p>Paula Lopes</p>
            </div>
            <div class='footer'>
                <p>Se não deseja receber mais estes emails, pode cancelar a subscrição <a href='" . SITE_URL . "/unsubscribe.php'>aqui</a>.</p>
            </div>
        </body>
        </html>
        ";
        
        // Criar registo de envio
        $stmt = $pdo->prepare("INSERT INTO newsletter_sends (article_id, subject, content, recipients_count) VALUES (?, ?, ?, ?)");
        $stmt->execute([$article_id, $subject, $content, count($subscribers)]);
        $send_id = $pdo->lastInsertId();
        
        // Enviar emails
        $sent_count = 0;
        foreach ($subscribers as $subscriber) {
            if (sendEmail($subscriber['email'], $subject, $content)) {
                $sent_count++;
                // Log do envio
                $stmt = $pdo->prepare("INSERT INTO email_logs (subscriber_id, send_id, email, status) VALUES (?, ?, ?, 'sent')");
                $stmt->execute([$subscriber['id'], $send_id, $subscriber['email']]);
                
                // Atualizar última data de envio
                $stmt = $pdo->prepare("UPDATE newsletter_subscribers SET last_email_sent = NOW() WHERE id = ?");
                $stmt->execute([$subscriber['id']]);
            } else {
                // Log do erro
                $stmt = $pdo->prepare("INSERT INTO email_logs (subscriber_id, send_id, email, status, error_message) VALUES (?, ?, ?, 'failed', 'Erro no envio')");
                $stmt->execute([$subscriber['id'], $send_id, $subscriber['email']]);
            }
        }
        
        return $sent_count;
        
    } catch(PDOException $e) {
        error_log("Erro ao enviar newsletter: " . $e->getMessage());
        return false;
    }
}

// Função para verificar e enviar newsletters para novos artigos
function checkAndSendNewsletters() {
    global $pdo;
    
    try {
        // Buscar artigos publicados nas últimas 24 horas que ainda não tiveram newsletter enviada
        $stmt = $pdo->prepare("
            SELECT ba.* FROM blog_articles ba 
            LEFT JOIN newsletter_sends ns ON ba.id = ns.article_id 
            WHERE ba.status = 'published' 
            AND ba.published_at >= DATE_SUB(NOW(), INTERVAL 1 DAY)
            AND ns.id IS NULL
        ");
        $stmt->execute();
        $new_articles = $stmt->fetchAll(PDO::FETCH_ASSOC);
        
        $total_sent = 0;
        foreach ($new_articles as $article) {
            $sent = sendNewsletterForNewArticle($article['id']);
            if ($sent) {
                $total_sent += $sent;
            }
        }
        
        return $total_sent;
        
    } catch(PDOException $e) {
        error_log("Erro ao verificar newsletters: " . $e->getMessage());
        return false;
    }
}

// Executar se chamado diretamente
if (basename(__FILE__) == basename($_SERVER['SCRIPT_NAME'])) {
    $sent_count = checkAndSendNewsletters();
    echo "Newsletters enviadas: " . $sent_count;
}
?>
