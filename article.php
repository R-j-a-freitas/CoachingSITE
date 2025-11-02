<?php
require_once 'config.php';

// Conectar à base de dados
$pdo = getDBConnection();

// Obter slug do artigo
$slug = $_GET['slug'] ?? '';

if (!$slug) {
    header('Location: blog.php');
    exit;
}

// Buscar artigo por slug
$stmt = $pdo->prepare("SELECT * FROM blog_articles WHERE slug = ? AND status = 'published'");
$stmt->execute([$slug]);
$article = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$article) {
    header('Location: blog.php');
    exit;
}

// Buscar artigos relacionados (últimos 3 artigos)
$stmt = $pdo->prepare("SELECT title, slug, excerpt, published_at FROM blog_articles WHERE status = 'published' AND slug != ? ORDER BY published_at DESC LIMIT 3");
$stmt->execute([$slug]);
$related_articles = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?= htmlspecialchars($article['title']) ?> - Paula Lopes Blog</title>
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

    <!-- Article Content -->
    <section class="article-content">
        <div class="container">
            <div class="article-layout">
                <!-- Main Article -->
                <article class="main-article">
                    <div class="article-header">
                        <div class="article-meta">
                            <span class="article-date"><?= date('d/m/Y', strtotime($article['published_at'])) ?></span>
                            <span class="article-author"><?= htmlspecialchars($article['author']) ?></span>
                        </div>
                        <h1 class="article-title"><?= htmlspecialchars($article['title']) ?></h1>
                    </div>
                    
                    <div class="article-body">
                        <?= $article['content'] ?>
                    </div>
                    
                    <div class="article-footer">
                        <a href="blog.php" class="back-to-blog">← Voltar ao Blog</a>
                    </div>
                </article>

                <!-- Sidebar -->
                <aside class="article-sidebar">
                    <!-- Newsletter Subscription -->
                    <div class="newsletter-widget">
                        <h3>Newsletter</h3>
                        <p>Receba as nossas reflexões e novidades diretamente no seu email.</p>
                        <a href="blog.php" class="btn btn-primary">Subscrever Newsletter</a>
                    </div>

                    <!-- Related Articles -->
                    <?php if (!empty($related_articles)): ?>
                        <div class="related-articles-widget">
                            <h3>Artigos Relacionados</h3>
                            <ul>
                                <?php foreach ($related_articles as $related): ?>
                                    <li>
                                        <a href="article.php?slug=<?= $related['slug'] ?>">
                                            <?= htmlspecialchars($related['title']) ?>
                                        </a>
                                        <span class="related-date"><?= date('d/m/Y', strtotime($related['published_at'])) ?></span>
                                    </li>
                                <?php endforeach; ?>
                            </ul>
                        </div>
                    <?php endif; ?>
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
