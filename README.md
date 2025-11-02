# Paula Lopes - Coaching Educativo

Sistema completo de website com blog e newsletter para Paula Lopes - Coaching Educativo.

## 🚀 Funcionalidades

### Website Principal
- Design responsivo com tema de botas e cores douradas
- Seções: Sobre, Coaching, Benefícios, Contacto
- Ilustração simbólica das botas (adulta e infantil)
- Navegação suave entre secções

### Blog
- Sistema de artigos com gestão completa
- Página de listagem de artigos
- Página individual de cada artigo
- Sistema de slugs para URLs amigáveis
- Estados: Rascunho e Publicado

### Newsletter
- Sistema de subscrição com validação
- Base de dados de subscritores (nome, email, idade)
- Envio automático quando novo artigo é publicado
- Templates HTML para emails
- Sistema de cancelamento de subscrição

### Painel de Administração
- Login seguro para administradores
- Gestão completa de artigos (criar, editar, eliminar)
- Gestão de subscritores da newsletter
- Envio manual de newsletters
- Histórico de envios
- Interface intuitiva com tabs

## 📁 Estrutura de Ficheiros

```
/
├── index.html              # Página principal
├── styles.css              # Estilos principais
├── script.js               # JavaScript principal
├── blog.php                # Página do blog
├── blog-styles.css         # Estilos do blog
├── article.php             # Página individual do artigo
├── admin.php               # Painel de administração
├── admin-styles.css        # Estilos do admin
├── admin-script.js         # JavaScript do admin
├── config.php              # Configurações e funções
├── database.sql            # Script da base de dados
├── newsletter-send.php     # Script de envio automático
├── unsubscribe.php         # Página de cancelamento
└── README.md               # Este ficheiro
```

## 🗄️ Base de Dados

### Tabelas Principais
- `blog_articles` - Artigos do blog
- `newsletter_subscribers` - Subscritores da newsletter
- `newsletter_sends` - Histórico de envios
- `email_logs` - Logs de emails enviados

### Configuração
1. Execute o script `database.sql` para criar as tabelas
2. Configure as credenciais em `config.php`
3. Ajuste as configurações de email SMTP

## ⚙️ Configuração

### 1. Base de Dados
```php
// config.php
define('DB_HOST', 'localhost');
define('DB_NAME', 'paula_lopes_blog');
define('DB_USER', 'seu_utilizador');
define('DB_PASS', 'sua_palavra_passe');
```

### 2. Email
```php
// config.php
define('SMTP_HOST', 'smtp.gmail.com');
define('SMTP_PORT', 587);
define('SMTP_USERNAME', 'seu_email@gmail.com');
define('SMTP_PASSWORD', 'sua_senha_app');
```

### 3. Administração
```php
// config.php
define('ADMIN_USERNAME', 'admin');
define('ADMIN_PASSWORD', 'senha_segura');
```

## 🚀 Instalação

1. **Configurar Servidor Web**
   - Apache/Nginx com PHP 7.4+
   - MySQL/MariaDB
   - Extensões PHP: PDO, mbstring

2. **Base de Dados**
   ```sql
   mysql -u root -p < database.sql
   ```

3. **Configurações**
   - Editar `config.php` com suas credenciais
   - Configurar SMTP para envio de emails
   - Ajustar URLs do site

4. **Permissões**
   ```bash
   chmod 755 /caminho/para/site/
   ```

## 📧 Newsletter Automática

### Envio Automático
O sistema envia automaticamente newsletter quando:
- Um novo artigo é publicado
- O artigo tem status 'published'
- Existem subscritores ativos

### Configurar Cron Job
```bash
# Executar a cada hora
0 * * * * /usr/bin/php /caminho/para/newsletter-send.php
```

### Envio Manual
- Acesso através do painel admin
- Seleção de artigo base
- Personalização de assunto e conteúdo
- Envio para todos os subscritores ativos

## 🎨 Personalização

### Cores e Tema
```css
:root {
    --primary-gold: #D4AF37;
    --secondary-gold: #F4E4BC;
    --warm-brown: #8B4513;
    --earth-brown: #A0522D;
    --soft-cream: #F5F5DC;
    --warm-white: #FFF8DC;
}
```

### Imagens
- Substituir `Imagens/ilustracaobotas.png` pela sua imagem
- Manter proporções e qualidade
- Formatos suportados: JPG, PNG, WebP

## 🔒 Segurança

### Medidas Implementadas
- Validação de dados de entrada
- Prepared statements (PDO)
- Sanitização de output
- Proteção contra XSS
- Validação de email
- Sistema de login seguro

### Recomendações
- Alterar credenciais padrão do admin
- Usar HTTPS em produção
- Configurar firewall
- Fazer backups regulares
- Atualizar dependências

## 📱 Responsividade

O site é totalmente responsivo com:
- Design mobile-first
- Breakpoints para tablet e desktop
- Menu hamburger para mobile
- Imagens adaptáveis
- Tipografia escalável

## 🚀 Deploy

### Produção
1. Configurar domínio e SSL
2. Ajustar URLs em `config.php`
3. Configurar SMTP de produção
4. Otimizar imagens
5. Configurar cache
6. Monitorizar logs

### Backup
```bash
# Base de dados
mysqldump -u root -p paula_lopes_blog > backup.sql

# Ficheiros
tar -czf site-backup.tar.gz /caminho/para/site/
```

## 📞 Suporte

Para questões técnicas ou personalizações adicionais, contacte o desenvolvedor.

---

**Paula Lopes - Coaching Educativo**  
*Caminhar ao Lado, Construir o Futuro*
