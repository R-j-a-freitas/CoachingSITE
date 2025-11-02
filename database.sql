-- Base de dados para Blog e Newsletter
-- Execute este script para criar as tabelas necessárias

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
    author VARCHAR(100) DEFAULT 'Paula Lopes',
    status ENUM('draft', 'published') DEFAULT 'draft',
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
    status ENUM('active', 'unsubscribed') DEFAULT 'active',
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
    status ENUM('sent', 'failed', 'bounced') DEFAULT 'sent',
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    error_message TEXT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES newsletter_subscribers(id) ON DELETE CASCADE,
    FOREIGN KEY (send_id) REFERENCES newsletter_sends(id) ON DELETE CASCADE
);

-- Inserir alguns artigos de exemplo
INSERT INTO blog_articles (title, slug, content, excerpt, status, published_at) VALUES
('O Poder do Coaching Educativo', 'poder-coaching-educativo', 
'<p>O coaching educativo representa uma abordagem transformadora no processo de aprendizagem...</p>', 
'Descubra como o coaching educativo pode transformar a forma como aprendemos e ensinamos.', 
'published', NOW()),

('Caminhar ao Lado: A Essência da Educação', 'caminhar-lado-essencia-educacao',
'<p>Educar é muito mais do que transmitir conhecimento. É caminhar ao lado...</p>',
'Reflexões sobre o verdadeiro significado da educação e do crescimento conjunto.',
'published', NOW()),

('Construindo o Futuro Passo a Passo', 'construindo-futuro-passo-passo',
'<p>Cada passo no caminho da educação é uma construção do futuro...</p>',
'Como cada pequeno progresso contribui para um futuro melhor e mais promissor.',
'draft', NULL);

-- Inserir alguns subscritores de exemplo
INSERT INTO newsletter_subscribers (name, email, age) VALUES
('Maria Silva', 'maria.silva@email.com', 35),
('João Santos', 'joao.santos@email.com', 28),
('Ana Costa', 'ana.costa@email.com', 42);
