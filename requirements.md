# 📋 Requirements - Paula Lopes Coaching Educativo

## 🎯 **Visão Geral**
Sistema completo de blog e newsletter para coaching educativo, desenvolvido em PHP com base de dados MySQL.

---

## 🖥️ **Sistema Operativo**

### **Suportado:**
- ✅ **Windows 10/11** (recomendado)
- ✅ **Linux Ubuntu 18.04+**
- ✅ **macOS 10.15+**

### **Requisitos Mínimos:**
- **RAM:** 2GB (4GB recomendado)
- **Disco:** 500MB (2GB recomendado)
- **Processador:** Dual-core 2GHz+

---

## 🌐 **Servidor Web**

### **Opção 1: XAMPP (Recomendado para Windows)**
```bash
# Download: https://www.apachefriends.org/download.html
# Versão: 8.0+ (PHP 8.0+)
# Componentes: Apache, MySQL, PHP, phpMyAdmin
```

### **Opção 2: WAMP (Windows)**
```bash
# Download: https://www.wampserver.com/
# Versão: 3.2+
# Componentes: Apache, MySQL, PHP, phpMyAdmin
```

### **Opção 3: LAMP (Linux)**
```bash
sudo apt update
sudo apt install apache2 mysql-server php php-mysql php-mbstring
sudo systemctl start apache2 mysql
```

### **Opção 4: MAMP (macOS)**
```bash
# Download: https://www.mamp.info/
# Versão: 6.0+
```

---

## 🐘 **PHP**

### **Versão:**
- **Mínimo:** PHP 7.4
- **Recomendado:** PHP 8.0+
- **Testado:** PHP 7.4, 8.0, 8.1, 8.2

### **Extensões Necessárias:**
```ini
; Extensões obrigatórias
extension=pdo
extension=pdo_mysql
extension=mbstring
extension=openssl
extension=curl
extension=gd
extension=xml
extension=zip
extension=json
extension=session
extension=mail

; Extensões opcionais (recomendadas)
extension=fileinfo
extension=filter
extension=hash
extension=iconv
extension=intl
```

---

## 🗄️ **Base de Dados**

### **MySQL/MariaDB:**
- **Versão:** MySQL 5.7+ ou MariaDB 10.3+
- **Charset:** UTF-8
- **Engine:** InnoDB

### **Configuração:**
```sql
-- Criar base de dados
CREATE DATABASE paula_lopes_blog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Utilizador (opcional)
CREATE USER 'paula_user'@'localhost' IDENTIFIED BY 'senha_segura';
GRANT ALL PRIVILEGES ON paula_lopes_blog.* TO 'paula_user'@'localhost';
FLUSH PRIVILEGES;
```

### **Tabelas Necessárias:**
- `blog_articles` - Artigos do blog
- `newsletter_subscribers` - Subscritores
- `newsletter_sends` - Envios de newsletter
- `email_logs` - Logs de email

---

## 📧 **Email (Newsletter)**

### **SMTP Configuração:**
```php
// Gmail
SMTP_HOST = 'smtp.gmail.com'
SMTP_PORT = 587
SMTP_USERNAME = 'seu-email@gmail.com'
SMTP_PASSWORD = 'senha-aplicacao'

// Outlook
SMTP_HOST = 'smtp-mail.outlook.com'
SMTP_PORT = 587

// Yahoo
SMTP_HOST = 'smtp.mail.yahoo.com'
SMTP_PORT = 587
```

### **Requisitos:**
- Conta de email com SMTP
- Autenticação de 2 fatores (Gmail)
- Senha de aplicação (Gmail)

---

## 🔒 **Segurança**

### **Produção:**
- **SSL/TLS:** Certificado válido
- **HTTPS:** Obrigatório
- **Firewall:** Portas 80, 443
- **Backup:** Automático diário

### **Desenvolvimento:**
- **Localhost:** Aceitável
- **Credenciais:** Alterar padrões
- **Logs:** Monitorizar erros

---

## 📁 **Estrutura de Ficheiros**

### **Obrigatórios:**
```
SITE/
├── index.html              # Página principal
├── blog.php                # Blog
├── admin.php               # Administração
├── config.php              # Configurações
├── database.sql            # Script da BD
├── styles.css              # Estilos principais
├── blog-styles.css         # Estilos do blog
├── admin-styles.css        # Estilos do admin
├── script.js               # JavaScript principal
├── admin-script.js         # JavaScript do admin
├── newsletter-send.php     # Envio automático
├── unsubscribe.php         # Cancelamento
└── Imagens/                # Pasta de imagens
    ├── ilustracaobotas.png
    ├── botanano.jpeg
    ├── botas.jpeg
    └── listracaobota.jpeg
```

### **Opcionais:**
```
SITE/
├── quick-start.html        # Guia de instalação
├── debug-info.html         # Debug completo
├── fix-common-issues.php   # Correção automática
├── setup-guide.md          # Documentação
├── requirements.txt         # Este ficheiro
└── README.md              # Documentação principal
```

---

## 🚀 **Instalação Rápida**

### **Windows (XAMPP):**
1. **Download:** https://www.apachefriends.org/download.html
2. **Instalar** e executar XAMPP Control Panel
3. **Iniciar** Apache e MySQL
4. **Copiar** ficheiros para `C:\xampp\htdocs\SITE\`
5. **Acessar:** http://localhost/SITE/

### **Linux (LAMP):**
```bash
# Instalar dependências
sudo apt update
sudo apt install apache2 mysql-server php php-mysql php-mbstring

# Iniciar serviços
sudo systemctl start apache2 mysql
sudo systemctl enable apache2 mysql

# Configurar MySQL
sudo mysql_secure_installation

# Copiar ficheiros
sudo cp -r SITE/ /var/www/html/
sudo chown -R www-data:www-data /var/www/html/SITE/
```

### **Docker (Opcional):**
```dockerfile
FROM php:8.1-apache
RUN docker-php-ext-install pdo pdo_mysql mbstring
COPY . /var/www/html/
EXPOSE 80
```

---

## 🧪 **Ambiente de Desenvolvimento**

### **Ferramentas Recomendadas:**
- **Editor:** Visual Studio Code
- **Base de Dados:** phpMyAdmin, MySQL Workbench
- **Debug:** Xdebug (opcional)
- **Versionamento:** Git

### **Configurações de Desenvolvimento:**
```php
// config.php - Desenvolvimento
define('DB_HOST', 'localhost');
define('DB_NAME', 'paula_lopes_blog');
define('DB_USER', 'root');
define('DB_PASS', '');
define('SITE_URL', 'http://localhost/SITE');
```

---

## 📊 **Monitorização**

### **Logs Importantes:**
- **Apache:** `/var/log/apache2/error.log`
- **PHP:** `php.ini` - `log_errors = On`
- **MySQL:** `/var/log/mysql/error.log`

### **Métricas:**
- **Uptime:** 99.9%+
- **Response Time:** <200ms
- **Memory Usage:** <512MB
- **CPU Usage:** <50%

---

## 🔄 **Backup**

### **Base de Dados:**
```bash
# Backup
mysqldump -u root -p paula_lopes_blog > backup_$(date +%Y%m%d).sql

# Restore
mysql -u root -p paula_lopes_blog < backup_20241201.sql
```

### **Ficheiros:**
```bash
# Backup completo
tar -czf site_backup_$(date +%Y%m%d).tar.gz /path/to/SITE/

# Restore
tar -xzf site_backup_20241201.tar.gz
```

---

## 🆘 **Suporte**

### **Ficheiros de Ajuda:**
- **`quick-start.html`** - Guia visual de instalação
- **`debug-info.html`** - Debug completo
- **`fix-common-issues.php`** - Correção automática
- **`README.md`** - Documentação principal

### **Problemas Comuns:**
1. **PHP não encontrado** → Instalar XAMPP/WAMP
2. **Erro de conexão BD** → Verificar MySQL
3. **Estilos não carregam** → Verificar caminhos
4. **Email não envia** → Configurar SMTP

---

## 📈 **Escalabilidade**

### **Para Alto Tráfego:**
- **CDN:** Cloudflare, AWS CloudFront
- **Cache:** Redis, Memcached
- **Load Balancer:** Nginx, HAProxy
- **Database:** Master-Slave, Clustering

### **Para Produção:**
- **Servidor:** VPS, Cloud (AWS, DigitalOcean)
- **SSL:** Let's Encrypt, Certificado comercial
- **Monitorização:** New Relic, DataDog
- **Backup:** Automático, Off-site

---

**Paula Lopes - Coaching Educativo**  
*Caminhar ao Lado, Construir o Futuro*
