# 🚀 Guia de Instalação - Paula Lopes Blog

## 📋 Pré-requisitos

### Opção 1: XAMPP (Recomendado para Windows)
1. **Download:** https://www.apachefriends.org/download.html
2. **Instalação:** Executar o instalador
3. **Iniciar:** Abrir XAMPP Control Panel
4. **Ativar:** Apache e MySQL

### Opção 2: WAMP
1. **Download:** https://www.wampserver.com/
2. **Instalação:** Executar o instalador
3. **Iniciar:** WAMP Server
4. **Verificar:** Ícone verde na barra de tarefas

### Opção 3: Servidor PHP Built-in
1. **Instalar PHP:** https://www.php.net/downloads
2. **Adicionar ao PATH:** Configurar variáveis de ambiente
3. **Executar:** `php -S localhost:8000`

## 🗂️ Instalação dos Ficheiros

### 1. Copiar Ficheiros
```
Copiar todos os ficheiros para:
- XAMPP: C:\xampp\htdocs\SITE\
- WAMP: C:\wamp64\www\SITE\
- Ou qualquer pasta do servidor web
```

### 2. Verificar Estrutura
```
SITE/
├── index.html
├── blog.php
├── admin.php
├── config.php
├── database.sql
├── styles.css
├── blog-styles.css
├── admin-styles.css
├── script.js
├── admin-script.js
├── newsletter-send.php
├── unsubscribe.php
└── Imagens/
    └── ilustracaobotas.png
```

## 🗄️ Configuração da Base de Dados

### 1. Aceder ao phpMyAdmin
- **URL:** http://localhost/phpmyadmin
- **Utilizador:** root
- **Palavra-passe:** (deixar vazio ou a que configurou)

### 2. Criar Base de Dados
```sql
CREATE DATABASE paula_lopes_blog;
```

### 3. Executar Script
1. Selecionar a base de dados `paula_lopes_blog`
2. Clicar em "Importar"
3. Escolher o ficheiro `database.sql`
4. Clicar em "Executar"

### 4. Verificar Tabelas
Devem aparecer estas tabelas:
- `blog_articles`
- `newsletter_subscribers`
- `newsletter_sends`
- `email_logs`

## ⚙️ Configuração do Sistema

### 1. Editar config.php
```php
// Base de dados
define('DB_HOST', 'localhost');
define('DB_NAME', 'paula_lopes_blog');
define('DB_USER', 'root');
define('DB_PASS', ''); // Sua palavra-passe do MySQL

// Site
define('SITE_URL', 'http://localhost/SITE');
define('SITE_NAME', 'Paula Lopes - Coaching Educativo');

// Email (opcional)
define('FROM_EMAIL', 'seu-email@gmail.com');
define('FROM_NAME', 'Paula Lopes');

// Admin
define('ADMIN_USERNAME', 'admin');
define('ADMIN_PASSWORD', 'sua-senha-segura');
```

### 2. Configurar Email (Opcional)
Para newsletter automática:
```php
// Configurações SMTP
define('SMTP_HOST', 'smtp.gmail.com');
define('SMTP_PORT', 587);
define('SMTP_USERNAME', 'seu-email@gmail.com');
define('SMTP_PASSWORD', 'sua-senha-app');
```

## 🧪 Teste do Sistema

### 1. Página Principal
- **URL:** http://localhost/SITE/index.html
- **Verificar:** Design, navegação, imagem das botas

### 2. Blog
- **URL:** http://localhost/SITE/blog.php
- **Verificar:** Lista de artigos, formulário newsletter

### 3. Administração
- **URL:** http://localhost/SITE/admin.php
- **Utilizador:** admin
- **Palavra-passe:** admin123

### 4. Funcionalidades
- ✅ Criar artigo
- ✅ Publicar artigo
- ✅ Subscrever newsletter
- ✅ Enviar newsletter

## 🔧 Resolução de Problemas

### Problema: "Erro na conexão"
**Solução:**
1. Verificar se MySQL está a correr
2. Verificar credenciais em config.php
3. Verificar se a base de dados existe

### Problema: "Página não encontrada"
**Solução:**
1. Verificar se Apache está a correr
2. Verificar caminho dos ficheiros
3. Verificar permissões

### Problema: "Estilos não carregam"
**Solução:**
1. Verificar se ficheiros CSS existem
2. Verificar caminhos nos links
3. Verificar cache do browser

### Problema: "PHP não reconhecido"
**Solução:**
1. Instalar XAMPP/WAMP
2. Ou adicionar PHP ao PATH
3. Verificar se PHP está instalado

## 📧 Configuração de Email

### Gmail
1. Ativar autenticação de 2 fatores
2. Gerar palavra-passe de aplicação
3. Usar essa palavra-passe em config.php

### Outros Provedores
- **Outlook:** smtp-mail.outlook.com:587
- **Yahoo:** smtp.mail.yahoo.com:587
- **Custom:** Configurar SMTP do seu provedor

## 🚀 Produção

### 1. Segurança
- Alterar credenciais do admin
- Usar HTTPS
- Configurar firewall
- Fazer backups regulares

### 2. Performance
- Otimizar imagens
- Configurar cache
- Usar CDN
- Monitorizar logs

### 3. Backup
```bash
# Base de dados
mysqldump -u root -p paula_lopes_blog > backup.sql

# Ficheiros
tar -czf site-backup.tar.gz /caminho/para/site/
```

## 📞 Suporte

Se encontrar problemas:
1. Verificar logs do servidor
2. Verificar logs do PHP
3. Verificar logs do MySQL
4. Usar ferramentas de desenvolvimento do browser

---

**Paula Lopes - Coaching Educativo**  
*Caminhar ao Lado, Construir o Futuro*
