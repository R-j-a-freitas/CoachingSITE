<?php
session_start();
require_once 'config.php';

// Verificar se está logado como admin
if (!isAdmin()) {
    if ($_POST && isset($_POST['login'])) {
        $username = $_POST['username'] ?? '';
        $password = $_POST['password'] ?? '';
        
        if (adminLogin($username, $password)) {
            header('Location: admin.php');
            exit;
        } else {
            $error_message = 'Credenciais inválidas.';
        }
    }
    ?>
    <!DOCTYPE html>
    <html lang="pt">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin - Paula Lopes</title>
        <link rel="stylesheet" href="styles.css">
        <link rel="stylesheet" href="admin-styles.css">
    </head>
    <body>
        <div class="admin-login">
            <div class="login-container">
                <h1>Área de Administração</h1>
                <form method="POST">
                    <?php if (isset($error_message)): ?>
                        <div class="error-message"><?= $error_message ?></div>
                    <?php endif; ?>
                    <div class="form-group">
                        <label for="username">Utilizador</label>
                        <input type="text" id="username" name="username" required>
                    </div>
                    <div class="form-group">
                        <label for="password">Palavra-passe</label>
                        <input type="password" id="password" name="password" required>
                    </div>
                    <button type="submit" name="login" class="btn btn-primary">Entrar</button>
                </form>
            </div>
        </div>
    </body>
    </html>
    <?php
    exit;
}

// Logout
if (isset($_GET['logout'])) {
    adminLogout();
    header('Location: admin.php');
    exit;
}

$pdo = getDBConnection();

// Processar ações
$message = '';
$message_type = '';

if ($_POST) {
    if (isset($_POST['create_article'])) {
        $title = trim($_POST['title']);
        $content = trim($_POST['content']);
        $excerpt = trim($_POST['excerpt']);
        $status = $_POST['status'];
        
        if ($title && $content) {
            $slug = generateSlug($title);
            $published_at = $status === 'published' ? date('Y-m-d H:i:s') : null;
            
            try {
                $stmt = $pdo->prepare("INSERT INTO blog_articles (title, slug, content, excerpt, status, published_at) VALUES (?, ?, ?, ?, ?, ?)");
                $stmt->execute([$title, $slug, $content, $excerpt, $status, $published_at]);
                $message = 'Artigo criado com sucesso!';
                $message_type = 'success';
            } catch(PDOException $e) {
                $message = 'Erro ao criar artigo: ' . $e->getMessage();
                $message_type = 'error';
            }
        } else {
            $message = 'Por favor, preencha todos os campos obrigatórios.';
            $message_type = 'error';
        }
    }
    
    if (isset($_POST['update_article'])) {
        $id = intval($_POST['article_id']);
        $title = trim($_POST['title']);
        $content = trim($_POST['content']);
        $excerpt = trim($_POST['excerpt']);
        $status = $_POST['status'];
        
        if ($title && $content) {
            $slug = generateSlug($title);
            $published_at = $status === 'published' ? date('Y-m-d H:i:s') : null;
            
            try {
                $stmt = $pdo->prepare("UPDATE blog_articles SET title = ?, slug = ?, content = ?, excerpt = ?, status = ?, published_at = ? WHERE id = ?");
                $stmt->execute([$title, $slug, $content, $excerpt, $status, $published_at, $id]);
                $message = 'Artigo atualizado com sucesso!';
                $message_type = 'success';
            } catch(PDOException $e) {
                $message = 'Erro ao atualizar artigo: ' . $e->getMessage();
                $message_type = 'error';
            }
        }
    }
    
    if (isset($_POST['delete_article'])) {
        $id = intval($_POST['article_id']);
        try {
            $stmt = $pdo->prepare("DELETE FROM blog_articles WHERE id = ?");
            $stmt->execute([$id]);
            $message = 'Artigo eliminado com sucesso!';
            $message_type = 'success';
        } catch(PDOException $e) {
            $message = 'Erro ao eliminar artigo: ' . $e->getMessage();
            $message_type = 'error';
        }
    }
    
    if (isset($_POST['toggle_subscriber_status'])) {
        $id = intval($_POST['subscriber_id']);
        $new_status = $_POST['new_status'];
        try {
            $stmt = $pdo->prepare("UPDATE newsletter_subscribers SET status = ? WHERE id = ?");
            $stmt->execute([$new_status, $id]);
            $message = 'Estado do subscritor atualizado com sucesso!';
            $message_type = 'success';
        } catch(PDOException $e) {
            $message = 'Erro ao atualizar estado: ' . $e->getMessage();
            $message_type = 'error';
        }
    }
    
    if (isset($_POST['delete_subscriber'])) {
        $id = intval($_POST['subscriber_id']);
        try {
            $stmt = $pdo->prepare("DELETE FROM newsletter_subscribers WHERE id = ?");
            $stmt->execute([$id]);
            $message = 'Subscritor eliminado com sucesso!';
            $message_type = 'success';
        } catch(PDOException $e) {
            $message = 'Erro ao eliminar subscritor: ' . $e->getMessage();
            $message_type = 'error';
        }
    }
    
    if (isset($_POST['send_newsletter'])) {
        $article_id = intval($_POST['article_id']);
        $subject = trim($_POST['subject']);
        $content = trim($_POST['content']);
        
        if ($article_id && $subject && $content) {
            try {
                // Obter subscritores ativos
                $stmt = $pdo->prepare("SELECT * FROM newsletter_subscribers WHERE status = 'active'");
                $stmt->execute();
                $subscribers = $stmt->fetchAll(PDO::FETCH_ASSOC);
                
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
                    }
                }
                
                $message = "Newsletter enviada para $sent_count subscritores!";
                $message_type = 'success';
            } catch(PDOException $e) {
                $message = 'Erro ao enviar newsletter: ' . $e->getMessage();
                $message_type = 'error';
            }
        }
    }
}

// Obter dados para exibir
$stmt = $pdo->query("SELECT * FROM blog_articles ORDER BY created_at DESC");
$articles = $stmt->fetchAll(PDO::FETCH_ASSOC);

$stmt = $pdo->query("SELECT * FROM newsletter_subscribers ORDER BY subscribed_at DESC");
$subscribers = $stmt->fetchAll(PDO::FETCH_ASSOC);

$stmt = $pdo->query("SELECT ns.*, COUNT(el.id) as emails_sent FROM newsletter_sends ns LEFT JOIN email_logs el ON ns.id = el.send_id GROUP BY ns.id ORDER BY ns.sent_at DESC");
$newsletter_sends = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin - Paula Lopes</title>
    <link rel="stylesheet" href="styles.css">
    <link rel="stylesheet" href="admin-styles.css">
</head>
<body>
    <div class="admin-container">
        <!-- Header -->
        <header class="admin-header">
            <div class="admin-nav">
                <h1>Administração - Paula Lopes</h1>
                <div class="admin-actions">
                    <a href="admin.php" class="btn btn-secondary">Dashboard</a>
                    <a href="admin.php?logout=1" class="btn btn-outline">Sair</a>
                </div>
            </div>
        </header>

        <!-- Messages -->
        <?php if ($message): ?>
            <div class="message <?= $message_type ?>"><?= $message ?></div>
        <?php endif; ?>

        <!-- Tabs -->
        <div class="admin-tabs">
            <button class="tab-btn active" data-tab="articles">Artigos</button>
            <button class="tab-btn" data-tab="subscribers">Subscritores</button>
            <button class="tab-btn" data-tab="newsletter">Newsletter</button>
        </div>

        <!-- Articles Tab -->
        <div class="tab-content active" id="articles">
            <div class="admin-section">
                <h2>Gestão de Artigos</h2>
                
                <!-- Create/Edit Article Form -->
                <div class="create-article">
                    <h3 id="form-title">Criar Novo Artigo</h3>
                    <form method="POST" class="article-form" id="article-form">
                        <input type="hidden" id="article_id" name="article_id" value="">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="title">Título</label>
                                <input type="text" id="title" name="title" required>
                            </div>
                            <div class="form-group">
                                <label for="status">Estado</label>
                                <select id="status" name="status">
                                    <option value="draft">Rascunho</option>
                                    <option value="published">Publicado</option>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="excerpt">Excerto</label>
                            <textarea id="excerpt" name="excerpt" rows="3"></textarea>
                        </div>
                        <div class="form-group">
                            <label for="content">Conteúdo</label>
                            <textarea id="content" name="content" rows="10" required></textarea>
                        </div>
                        <div class="form-actions">
                            <button type="submit" name="create_article" class="btn btn-primary" id="submit-btn">Criar Artigo</button>
                            <button type="button" class="btn btn-secondary" id="cancel-edit" style="display: none;">Cancelar Edição</button>
                        </div>
                    </form>
                </div>

                <!-- Articles List -->
                <div class="articles-list">
                    <h3>Artigos Existentes</h3>
                    <div class="articles-table">
                        <?php foreach ($articles as $article): ?>
                            <div class="article-row" 
                                 data-article-id="<?= $article['id'] ?>"
                                 data-title="<?= htmlspecialchars($article['title']) ?>"
                                 data-content="<?= htmlspecialchars($article['content']) ?>"
                                 data-excerpt="<?= htmlspecialchars($article['excerpt']) ?>"
                                 data-status="<?= $article['status'] ?>">
                                <div class="article-info">
                                    <h4><?= htmlspecialchars($article['title']) ?></h4>
                                    <p class="article-meta">
                                        <?= $article['status'] === 'published' ? 'Publicado' : 'Rascunho' ?> • 
                                        <?= date('d/m/Y H:i', strtotime($article['created_at'])) ?>
                                    </p>
                                </div>
                                <div class="article-actions">
                                    <button class="btn btn-small" onclick="editArticle(<?= $article['id'] ?>)">Editar</button>
                                    <form method="POST" style="display: inline;" onsubmit="return confirm('Tem certeza?')">
                                        <input type="hidden" name="article_id" value="<?= $article['id'] ?>">
                                        <button type="submit" name="delete_article" class="btn btn-small btn-danger">Eliminar</button>
                                    </form>
                                </div>
                            </div>
                        <?php endforeach; ?>
                    </div>
                </div>
            </div>
        </div>

        <!-- Subscribers Tab -->
        <div class="tab-content" id="subscribers">
            <div class="admin-section">
                <h2>Subscritores da Newsletter</h2>
                <div class="subscribers-stats">
                    <div class="stat-card">
                        <h3><?= count($subscribers) ?></h3>
                        <p>Total de Subscritores</p>
                    </div>
                    <div class="stat-card">
                        <h3><?= count(array_filter($subscribers, function($s) { return $s['status'] === 'active'; })) ?></h3>
                        <p>Ativos</p>
                    </div>
                    <div class="stat-card">
                        <h3><?= count(array_filter($subscribers, function($s) { return $s['status'] === 'inactive'; })) ?></h3>
                        <p>Inativos</p>
                    </div>
                </div>
                <div class="subscribers-table">
                    <table>
                        <thead>
                            <tr>
                                <th>Nome</th>
                                <th>Email</th>
                                <th>Idade</th>
                                <th>Estado</th>
                                <th>Data de Subscrição</th>
                                <th>Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($subscribers as $subscriber): ?>
                                <tr>
                                    <td><?= htmlspecialchars($subscriber['name']) ?></td>
                                    <td><?= htmlspecialchars($subscriber['email']) ?></td>
                                    <td><?= $subscriber['age'] ?></td>
                                    <td>
                                        <span class="status <?= $subscriber['status'] ?>">
                                            <?= $subscriber['status'] === 'active' ? 'Ativo' : 'Inativo' ?>
                                        </span>
                                    </td>
                                    <td><?= date('d/m/Y', strtotime($subscriber['subscribed_at'])) ?></td>
                                    <td>
                                        <form method="POST" style="display: inline;">
                                            <input type="hidden" name="subscriber_id" value="<?= $subscriber['id'] ?>">
                                            <input type="hidden" name="new_status" value="<?= $subscriber['status'] === 'active' ? 'inactive' : 'active' ?>">
                                            <button type="submit" name="toggle_subscriber_status" class="btn btn-small">
                                                <?= $subscriber['status'] === 'active' ? 'Desativar' : 'Ativar' ?>
                                            </button>
                                        </form>
                                        <form method="POST" style="display: inline;" onsubmit="return confirm('Tem certeza que deseja eliminar este subscritor?')">
                                            <input type="hidden" name="subscriber_id" value="<?= $subscriber['id'] ?>">
                                            <button type="submit" name="delete_subscriber" class="btn btn-small btn-danger">Eliminar</button>
                                        </form>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Newsletter Tab -->
        <div class="tab-content" id="newsletter">
            <div class="admin-section">
                <h2>Gestão de Newsletter</h2>
                
                <!-- Newsletter Stats -->
                <div class="newsletter-stats">
                    <div class="stat-card">
                        <h3><?= count(array_filter($subscribers, function($s) { return $s['status'] === 'active'; })) ?></h3>
                        <p>Subscritores Ativos</p>
                    </div>
                    <div class="stat-card">
                        <h3><?= count($newsletter_sends) ?></h3>
                        <p>Newsletters Enviadas</p>
                    </div>
                    <div class="stat-card">
                        <h3><?= array_sum(array_column($newsletter_sends, 'emails_sent')) ?></h3>
                        <p>Total de Emails Enviados</p>
                    </div>
                </div>
                
                <!-- Send Newsletter Form -->
                <div class="newsletter-form-section">
                    <h3>Enviar Newsletter</h3>
                    <form method="POST" class="newsletter-form">
                        <div class="form-group">
                            <label for="article_id">Artigo Base</label>
                            <select id="article_id" name="article_id" required>
                                <option value="">Selecionar artigo...</option>
                                <?php foreach ($articles as $article): ?>
                                    <option value="<?= $article['id'] ?>"><?= htmlspecialchars($article['title']) ?></option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="subject">Assunto do Email</label>
                            <input type="text" id="subject" name="subject" required>
                        </div>
                        <div class="form-group">
                            <label for="content">Conteúdo do Email</label>
                            <textarea id="content" name="content" rows="10" required></textarea>
                        </div>
                        <div class="form-group">
                            <label>
                                <input type="checkbox" name="send_to_all" checked> 
                                Enviar para todos os subscritores ativos (<?= count(array_filter($subscribers, function($s) { return $s['status'] === 'active'; })) ?>)
                            </label>
                        </div>
                        <button type="submit" name="send_newsletter" class="btn btn-primary">Enviar Newsletter</button>
                    </form>
                </div>

                <!-- Newsletter History -->
                <div class="newsletter-history">
                    <h3>Histórico de Envios</h3>
                    <div class="sends-list">
                        <?php if (empty($newsletter_sends)): ?>
                            <p class="no-data">Nenhuma newsletter enviada ainda.</p>
                        <?php else: ?>
                            <?php foreach ($newsletter_sends as $send): ?>
                                <div class="send-item">
                                    <div class="send-info">
                                        <h4><?= htmlspecialchars($send['subject']) ?></h4>
                                        <p>Enviado em <?= date('d/m/Y H:i', strtotime($send['sent_at'])) ?> • <?= $send['emails_sent'] ?> emails enviados</p>
                                        <div class="send-actions">
                                            <button class="btn btn-small" onclick="viewNewsletterDetails(<?= $send['id'] ?>)">Ver Detalhes</button>
                                        </div>
                                    </div>
                                </div>
                            <?php endforeach; ?>
                        <?php endif; ?>
                    </div>
                </div>
                
                <!-- Newsletter Templates -->
                <div class="newsletter-templates">
                    <h3>Templates de Newsletter</h3>
                    <div class="templates-grid">
                        <div class="template-card" onclick="useTemplate('new_article')">
                            <h4>Novo Artigo</h4>
                            <p>Template para anunciar novos artigos</p>
                        </div>
                        <div class="template-card" onclick="useTemplate('welcome')">
                            <h4>Boas-vindas</h4>
                            <p>Template de boas-vindas para novos subscritores</p>
                        </div>
                        <div class="template-card" onclick="useTemplate('monthly')">
                            <h4>Newsletter Mensal</h4>
                            <p>Template para newsletter mensal</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="admin-script-fixed.js"></script>
</body>
</html>
