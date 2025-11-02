# 📧 Configuração Automática do Gmail - Paula Lopes Coaching Educativo

## 🎯 **Scripts Disponíveis**

### **1. `setup-gmail-simple.bat` - Configuração Simples (Recomendado)**
```bash
# Duplo clique para executar
setup-gmail-simple.bat
```

**Funcionalidades:**
- ✅ **Interface simples** - Apenas inserir email e senha
- ✅ **Atualização automática** do config.php
- ✅ **Script de teste** criado automaticamente
- ✅ **Teste imediato** de envio de email

### **2. `configure-gmail.bat` - Configuração Completa**
```bash
# Duplo clique para executar
configure-gmail.bat
```

**Funcionalidades:**
- ✅ **Configuração completa** de todos os ficheiros
- ✅ **Múltiplos ficheiros** de configuração
- ✅ **Configuração avançada** de SMTP
- ✅ **Scripts de teste** detalhados

### **3. `configure-gmail.ps1` - PowerShell (Avançado)**
```powershell
# Executar no PowerShell
.\configure-gmail.ps1 -Email "seu_email@gmail.com" -Password "sua_senha_de_app"
```

**Parâmetros:**
- `-Email`: Email do Gmail
- `-Password`: Senha de app do Gmail
- `-TestEmail`: Testar envio imediatamente
- `-OpenAdmin`: Abrir painel admin automaticamente

## 🔧 **Como Usar**

### **Opção 1: Configuração Simples (Mais Fácil)**
1. **Duplo clique** em `setup-gmail-simple.bat`
2. **Inserir** email do Gmail
3. **Inserir** senha de app do Gmail
4. **Testar** envio de email
5. **Acessar** painel administrativo

### **Opção 2: Configuração Completa**
1. **Duplo clique** em `configure-gmail.bat`
2. **Seguir** instruções na tela
3. **Copiar** ficheiros gerados
4. **Testar** configuração

### **Opção 3: PowerShell (Avançado)**
```powershell
# Configuração com parâmetros
.\configure-gmail.ps1 -Email "coachpaulalopes@gmail.com" -Password "sua_senha_de_app" -TestEmail -OpenAdmin

# Configuração interativa
.\configure-gmail.ps1
```

## 📋 **Pré-requisitos do Gmail**

### **1. Ativar Autenticação de Dois Fatores (2FA)**
1. Acessar [myaccount.google.com](https://myaccount.google.com)
2. Ir para "Segurança"
3. Ativar "Verificação em duas etapas"

### **2. Gerar Senha de App**
1. Acessar [myaccount.google.com](https://myaccount.google.com)
2. Ir para "Segurança" → "Senhas de app"
3. Selecionar "Email" e "Outro (nome personalizado)"
4. Inserir "Paula Lopes Coaching"
5. **Copiar a senha gerada** (16 caracteres)

### **3. Configurações Adicionais**
- ✅ **Permitir acesso de apps menos seguros** (se necessário)
- ✅ **Verificar se 2FA está ativo**
- ✅ **Usar senha de app** (não a senha normal)

## 🧪 **Testar Configuração**

### **Teste Automático**
```bash
# Executar script de teste
test-gmail-email.bat
```

### **Teste Manual**
1. **Acessar** http://localhost:8000/admin.php
2. **Clicar** em "Teste de Email"
3. **Inserir** email de teste
4. **Enviar** email de teste
5. **Verificar** se chegou

### **Teste de Newsletter**
1. **Ir** para tab "Newsletter"
2. **Preencher** formulário
3. **Enviar** newsletter
4. **Verificar** se emails são enviados

## 🔍 **Resolução de Problemas**

### **❌ "Authentication failed"**
**Solução:**
- Verificar se 2FA está ativo
- Usar senha de app (não senha normal)
- Verificar se email está correto

### **❌ "Connection refused"**
**Solução:**
- Verificar se porta 587 está aberta
- Tentar porta 465 (SSL)
- Verificar firewall

### **❌ "Failed to connect to mailserver"**
**Solução:**
- Verificar configurações SMTP
- Usar script de configuração automática
- Verificar se Gmail permite acesso

### **❌ "Invalid credentials"**
**Solução:**
- Gerar nova senha de app
- Verificar se 2FA está ativo
- Usar email completo (com @gmail.com)

## 📁 **Ficheiros Criados/Atualizados**

### **Ficheiros Principais:**
- ✅ **`config.php`** - Configurações principais
- ✅ **`email-config.php`** - Configurações de email
- ✅ **`phpmailer-setup.php`** - Configuração PHPMailer

### **Scripts de Teste:**
- ✅ **`test-gmail-email.bat`** - Teste de envio
- ✅ **`setup-email.bat`** - Configuração manual
- ✅ **`test-email.php`** - Página de teste

### **Configurações:**
- ✅ **`php-email.ini`** - Configuração PHP.ini
- ✅ **`config-gmail.php`** - Backup de configuração

## 🎯 **Configurações SMTP**

### **Gmail (Recomendado)**
```
SMTP Host: smtp.gmail.com
SMTP Port: 587
Segurança: TLS
Autenticação: Sim
```

### **Outlook/Hotmail**
```
SMTP Host: smtp.office365.com
SMTP Port: 587
Segurança: TLS
Autenticação: Sim
```

### **Yahoo**
```
SMTP Host: smtp.mail.yahoo.com
SMTP Port: 587
Segurança: TLS
Autenticação: Sim
```

## 📞 **Suporte**

### **Guias Disponíveis:**
- **`GMAIL-SETUP-README.md`** - Este guia
- **`DEPLOY-README.md`** - Guia de deploy
- **`requirements.md`** - Requisitos do sistema

### **Scripts de Ajuda:**
- **`setup-gmail-simple.bat`** - Configuração simples
- **`configure-gmail.bat`** - Configuração completa
- **`test-gmail-email.bat`** - Teste de email

### **Páginas de Teste:**
- **`test-email.php`** - Página de teste no admin
- **`admin.php`** - Painel administrativo

---

**Paula Lopes - Coaching Educativo**  
*Caminhar ao Lado, Construir o Futuro*

## 🚀 **Resumo Rápido**

1. **Executar:** `setup-gmail-simple.bat`
2. **Inserir:** Email e senha de app do Gmail
3. **Testar:** Envio de email
4. **Acessar:** Painel administrativo
5. **Configurar:** Newsletter

**✅ Sistema de email completamente funcional!**


