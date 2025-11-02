<?php
// Script para corrigir problemas comuns
error_reporting(E_ALL);
ini_set('display_errors', 1);

echo "<h1>🔧 Correção de Problemas - Paula Lopes Blog</h1>";

// Verificar se config.php existe
if (!file_exists('config.php')) {
    echo "<div style='color: red;'>❌ config.php não encontrado!</div>";
    echo "<p>Criando config.php com configurações padrão...</p>";
    
    $config_content = '<?php
// Configuração da base de dados
define("DB_HOST", "localhost");
define("DB_NAME", "paula_lopes_blog");
define("DB_USER", "root");
define("DB_PASS", "");

// Configurações do site
define("SITE_URL", "http://localhost");
define("SITE_NAME", "Paula Lopes - Coaching Educativo");

// Configurações de email
define("SMTP_HOST", "smtp.gmail.com");
define("SMTP_PORT", 587);
define("SMTP_USERNAME", "coachpaulalopes@gmail.com");
define("SMTP_PASSWORD", "sua_senha_aqui");
define("FROM_EMAIL", "coachpaulalopes@gmail.com");
define("FROM_NAME", "Paula Lopes");

// Configurações de segurança
define("ADMIN_USERNAME", "admin");
define("ADMIN_PASSWORD", "admin123");

// Função para conectar à base de dados
function getDBConnection() {
    try {
        $pdo = new PDO("mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=utf8", DB_USER, DB_PASS);
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
        return $pdo;
    } catch(PDOException $e) {
        die("Erro na conexão: " . $e->getMessage());
    }
}

// Função para gerar slug
function generateSlug($title) {
    $slug = strtolower($title);
    $slug = preg_replace("/[^a-z0-9\s-]/", "", $slug);
    $slug = preg_replace("/[\s-]+/", "-", $slug);
    $slug = trim($slug, "-");
    return $slug;
}

// Função para enviar email
function sendEmail($to, $subject, $message, $isHTML = true) {
    $headers = "From: " . FROM_NAME . " <" . FROM_EMAIL . ">\r\n";
    $headers .= "Reply-To: " . FROM_EMAIL . "\r\n";
    $headers .= "X-Mailer: PHP/" . phpversion() . "\r\n";
    
    if ($isHTML) {
        $headers .= "Content-Type: text/html; charset=UTF-8\r\n";
    }
    
    return mail($to, $subject, $message, $headers);
}

// Função para verificar se é admin
function isAdmin() {
    return isset($_SESSION["admin_logged_in"]) && $_SESSION["admin_logged_in"] === true;
}

// Função para fazer login de admin
function adminLogin($username, $password) {
    if ($username === ADMIN_USERNAME && $password === ADMIN_PASSWORD) {
        $_SESSION["admin_logged_in"] = true;
        return true;
    }
    return false;
}

// Função para logout de admin
function adminLogout() {
    unset($_SESSION["admin_logged_in"]);
    session_destroy();
}
?>';
    
    file_put_contents('config.php', $config_content);
    echo "<div style='color: green;'>✅ config.php criado!</div>";
}

// Verificar se database.sql existe
if (!file_exists('database.sql')) {
    echo "<div style='color: red;'>❌ database.sql não encontrado!</div>";
    echo "<p>Criando database.sql...</p>";
    
    $sql_content = '-- Base de dados para Blog e Newsletter
CREATE DATABASE IF NOT EXISTS paula_lopes_blog;
USE paula_lopes_blog;

-- Tabela para artigos do blog
CREATE TABLE IF NOT EXISTS blog_articles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    content TEXT NOT NULL,
    excerpt TEXT,
    featured_image VARCHAR(255),
    author VARCHAR(100) DEFAULT "Paula Lopes",
    status ENUM("draft", "published") DEFAULT "draft",
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    published_at TIMESTAMP NULL
);

-- Tabela para subscritores da newsletter
CREATE TABLE IF NOT EXISTS newsletter_subscribers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    age INT,
    status ENUM("active", "unsubscribed") DEFAULT "active",
    subscribed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_email_sent TIMESTAMP NULL
);

-- Tabela para controlar envios de newsletter
CREATE TABLE IF NOT EXISTS newsletter_sends (
    id INT AUTO_INCREMENT PRIMARY KEY,
    article_id INT,
    subject VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    recipients_count INT DEFAULT 0,
    FOREIGN KEY (article_id) REFERENCES blog_articles(id) ON DELETE CASCADE
);

-- Tabela para logs de envio de emails
CREATE TABLE IF NOT EXISTS email_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    subscriber_id INT,
    send_id INT,
    email VARCHAR(255) NOT NULL,
    status ENUM("sent", "failed", "bounced") DEFAULT "sent",
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    error_message TEXT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES newsletter_subscribers(id) ON DELETE CASCADE,
    FOREIGN KEY (send_id) REFERENCES newsletter_sends(id) ON DELETE CASCADE
);

-- Inserir alguns artigos de exemplo
INSERT INTO blog_articles (title, slug, content, excerpt, status, published_at) VALUES
("O Poder do Coaching Educativo", "poder-coaching-educativo", 
"<p>O coaching educativo representa uma abordagem transformadora no processo de aprendizagem...</p>", 
"Descubra como o coaching educativo pode transformar a forma como aprendemos e ensinamos.", 
"published", NOW()),

("Caminhar ao Lado: A Essência da Educação", "caminhar-lado-essencia-educacao",
"<p>Educar é muito mais do que transmitir conhecimento. É caminhar ao lado...</p>",
"Reflexões sobre o verdadeiro significado da educação e do crescimento conjunto.",
"published", NOW()),

("Construindo o Futuro Passo a Passo", "construindo-futuro-passo-passo",
"<p>Cada passo no caminho da educação é uma construção do futuro...</p>",
"Como cada pequeno progresso contribui para um futuro melhor e mais promissor.",
"draft", NULL);

-- Inserir alguns subscritores de exemplo
INSERT INTO newsletter_subscribers (name, email, age) VALUES
("Maria Silva", "maria.silva@email.com", 35),
("João Santos", "joao.santos@email.com", 28),
("Ana Costa", "ana.costa@email.com", 42);';
    
    file_put_contents('database.sql', $sql_content);
    echo "<div style='color: green;'>✅ database.sql criado!</div>";
}

// Verificar ficheiros essenciais
$essential_files = [
    'index.html' => 'Página principal',
    'blog.php' => 'Página do blog',
    'admin.php' => 'Painel de administração',
    'styles.css' => 'Estilos principais',
    'blog-styles.css' => 'Estilos do blog',
    'admin-styles.css' => 'Estilos do admin',
    'script.js' => 'JavaScript principal',
    'admin-script.js' => 'JavaScript do admin'
];

echo "<h2>📁 Verificação de Ficheiros</h2>";
foreach ($essential_files as $file => $description) {
    if (file_exists($file)) {
        echo "<div style='color: green;'>✅ $file ($description)</div>";
    } else {
        echo "<div style='color: red;'>❌ $file ($description) - FALTANDO</div>";
    }
}

// Verificar extensões PHP
echo "<h2>🔧 Extensões PHP</h2>";
$required_extensions = ['pdo', 'pdo_mysql', 'mbstring'];
foreach ($required_extensions as $ext) {
    if (extension_loaded($ext)) {
        echo "<div style='color: green;'>✅ $ext</div>";
    } else {
        echo "<div style='color: red;'>❌ $ext - NÃO DISPONÍVEL</div>";
    }
}

// Teste de conexão à base de dados
echo "<h2>🗄️ Teste de Base de Dados</h2>";
try {
    require_once 'config.php';
    $pdo = getDBConnection();
    echo "<div style='color: green;'>✅ Conexão à base de dados: SUCESSO</div>";
    
    // Verificar tabelas
    $tables = ['blog_articles', 'newsletter_subscribers', 'newsletter_sends', 'email_logs'];
    foreach ($tables as $table) {
        $stmt = $pdo->query("SHOW TABLES LIKE '$table'");
        if ($stmt->rowCount() > 0) {
            echo "<div style='color: green;'>✅ Tabela '$table' existe</div>";
        } else {
            echo "<div style='color: red;'>❌ Tabela '$table' não existe</div>";
        }
    }
    
} catch (Exception $e) {
    echo "<div style='color: red;'>❌ Erro na base de dados: " . $e->getMessage() . "</div>";
    echo "<p><strong>Solução:</strong> Execute o script database.sql no phpMyAdmin</p>";
}

echo "<h2>🔗 Links de Teste</h2>";
echo "<ul>";
echo "<li><a href='index.html'>🏠 Página Principal</a></li>";
echo "<li><a href='blog.php'>📝 Blog</a></li>";
echo "<li><a href='admin.php'>⚙️ Administração</a></li>";
echo "<li><a href='debug-info.html'>🔧 Informações de Debug</a></li>";
echo "</ul>";

echo "<h2>📋 Próximos Passos</h2>";
echo "<ol>";
echo "<li>Se a base de dados não existir, execute database.sql no phpMyAdmin</li>";
echo "<li>Configure as credenciais em config.php</li>";
echo "<li>Teste o site acedendo aos links acima</li>";
echo "<li>Use o painel admin para criar artigos</li>";
echo "</ol>";
?>
