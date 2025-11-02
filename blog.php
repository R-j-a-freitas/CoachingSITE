<?php
require_once 'config.php';

// Conectar à base de dados
$pdo = getDBConnection();

// Obter artigos publicados
$stmt = $pdo->prepare("SELECT * FROM blog_articles WHERE status = 'published' ORDER BY published_at DESC");
$stmt->execute();
$articles = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Processar subscrição da newsletter
$newsletter_message = '';
if ($_POST && isset($_POST['newsletter_subscribe'])) {
    $name = trim($_POST['name']);
    $email = trim($_POST['email']);
    $age = intval($_POST['age']);
    
    if ($name && $email && filter_var($email, FILTER_VALIDATE_EMAIL)) {
        try {
            $stmt = $pdo->prepare("INSERT INTO newsletter_subscribers (name, email, age) VALUES (?, ?, ?)");
            $stmt->execute([$name, $email, $age]);
            $newsletter_message = '<div class="success-message">Obrigada pela subscrição! Receberá as nossas novidades por email.</div>';
        } catch(PDOException $e) {
            if ($e->getCode() == 23000) { // Duplicate entry
                $newsletter_message = '<div class="error-message">Este email já está subscrito na nossa newsletter.</div>';
            } else {
                $newsletter_message = '<div class="error-message">Erro ao processar a subscrição. Tente novamente.</div>';
            }
        }
    } else {
        $newsletter_message = '<div class="error-message">Por favor, preencha todos os campos corretamente.</div>';
    }
}
?>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blog - Paula Lopes Coaching Educativo</title>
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
                <ul class="nav-menu">
                    <li><a href="index.html">Início</a></li>
                    <li><a href="index.html#sobre">Sobre</a></li>
                    <li><a href="index.html#coaching">Coaching</a></li>
                    <li><a href="blog.php" class="active">Blog</a></li>
                    <li><a href="index.html#contacto">Contacto</a></li>
                </ul>
                <div class="hamburger">
                    <span></span>
                    <span></span>
                    <span></span>
                </div>
            </div>
        </nav>
    </header>

    <!-- Blog Hero Section -->
    <section class="blog-hero">
        <div class="container">
            <div class="blog-hero-content">
                <h1>Blog</h1>
                <p>Reflexões sobre coaching educativo, crescimento e aprendizagem</p>
            </div>
        </div>
    </section>

    <!-- Blog Content -->
    <section class="blog-content">
        <div class="container">
            <div class="blog-layout">
                <!-- Artigos -->
                <div class="articles-section">
                    <?php if (empty($articles)): ?>
                        <div class="no-articles">
                            <h3>Ainda não há artigos publicados.</h3>
                            <p>Volte em breve para ler as nossas reflexões sobre coaching educativo.</p>
                        </div>
                    <?php else: ?>
                        <?php foreach ($articles as $article): ?>
                            <article class="article-card">
                                <div class="article-meta">
                                    <span class="article-date"><?= date('d/m/Y', strtotime($article['published_at'])) ?></span>
                                    <span class="article-author"><?= htmlspecialchars($article['author']) ?></span>
                                </div>
                                <h2 class="article-title">
                                    <a href="article.php?slug=<?= $article['slug'] ?>"><?= htmlspecialchars($article['title']) ?></a>
                                </h2>
                                <?php if ($article['excerpt']): ?>
                                    <p class="article-excerpt"><?= htmlspecialchars($article['excerpt']) ?></p>
                                <?php endif; ?>
                                <a href="article.php?slug=<?= $article['slug'] ?>" class="read-more">Ler mais</a>
                            </article>
                        <?php endforeach; ?>
                    <?php endif; ?>
                </div>

                <!-- Sidebar -->
                <aside class="blog-sidebar">
                    <!-- Newsletter Subscription -->
                    <div class="newsletter-widget">
                        <h3>Newsletter</h3>
                        <p>Receba as nossas reflexões e novidades diretamente no seu email.</p>
                        
                        <?php if ($newsletter_message): ?>
                            <?= $newsletter_message ?>
                        <?php endif; ?>
                        
                        <form method="POST" class="newsletter-form">
                            <div class="form-group">
                                <label for="name">Nome</label>
                                <input type="text" id="name" name="name" required>
                            </div>
                            <div class="form-group">
                                <label for="email">Email</label>
                                <input type="email" id="email" name="email" required>
                            </div>
                            <div class="form-group">
                                <label for="age">Idade</label>
                                <input type="number" id="age" name="age" min="1" max="120">
                            </div>
                            <button type="submit" name="newsletter_subscribe" class="btn btn-primary">Subscrever</button>
                        </form>
                    </div>

                    <!-- Recent Articles -->
                    <div class="recent-articles-widget">
                        <h3>Artigos Recentes</h3>
                        <ul>
                            <?php foreach (array_slice($articles, 0, 5) as $article): ?>
                                <li>
                                    <a href="article.php?slug=<?= $article['slug'] ?>">
                                        <?= htmlspecialchars($article['title']) ?>
                                    </a>
                                </li>
                            <?php endforeach; ?>
                        </ul>
                    </div>
                </aside>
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
                <div class="footer-links">
                    <a href="index.html">Início</a>
                    <a href="index.html#sobre">Sobre</a>
                    <a href="index.html#coaching">Coaching</a>
                    <a href="blog.php">Blog</a>
                    <a href="index.html#contacto">Contacto</a>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2024 Paula Lopes – Todos os direitos reservados.</p>
            </div>
        </div>
    </footer>

    <script src="script.js"></script>
</body>
</html>
