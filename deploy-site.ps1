# Paula Lopes - Deploy do Site
# Script PowerShell para deploy automático

param(
    [string]$Target = "both",
    [switch]$SkipDatabase = $false,
    [switch]$SkipServers = $false
)

# Configurações
$XAMPP_PATH = "C:\xampp\htdocs\SITE"
$WAMP_PATH = "C:\wamp64\www\SITE"
$SOURCE_PATH = Get-Location

# Função para mostrar progresso
function Write-Progress-Step {
    param([string]$Message, [string]$Status = "Info")
    
    $color = switch ($Status) {
        "Success" { "Green" }
        "Error" { "Red" }
        "Warning" { "Yellow" }
        default { "White" }
    }
    
    Write-Host $Message -ForegroundColor $color
}

# Função para verificar se XAMPP está instalado
function Test-XAMPP {
    return (Test-Path "C:\xampp\htdocs")
}

# Função para verificar se WAMP está instalado
function Test-WAMP {
    return (Test-Path "C:\wamp64\www")
}

# Função para copiar ficheiros
function Copy-SiteFiles {
    param([string]$Destination)
    
    Write-Progress-Step "Copiando ficheiros para $Destination..." "Info"
    
    # Criar pasta se não existir
    if (!(Test-Path $Destination)) {
        New-Item -ItemType Directory -Path $Destination -Force | Out-Null
    }
    
    # Copiar ficheiros
    $fileTypes = @("*.html", "*.php", "*.css", "*.js", "*.sql", "*.md", "*.txt")
    
    foreach ($fileType in $fileTypes) {
        $files = Get-ChildItem -Path $SOURCE_PATH -Filter $fileType
        foreach ($file in $files) {
            Copy-Item $file.FullName $Destination -Force
            Write-Progress-Step "  ✅ $($file.Name)" "Success"
        }
    }
    
    # Copiar pasta de imagens
    if (Test-Path "Imagens") {
        Copy-Item "Imagens" "$Destination\Imagens" -Recurse -Force
        Write-Progress-Step "  ✅ Pasta Imagens" "Success"
    }
    
    # Copiar pasta docker
    if (Test-Path "docker") {
        Copy-Item "docker" "$Destination\docker" -Recurse -Force
        Write-Progress-Step "  ✅ Pasta docker" "Success"
    }
    
    Write-Progress-Step "Ficheiros copiados com sucesso!" "Success"
}

# Função para configurar base de dados
function Setup-Database {
    Write-Progress-Step "Configurando base de dados..." "Info"
    
    # Encontrar MySQL
    $mysqlPath = $null
    if (Test-Path "C:\xampp\mysql\bin\mysql.exe") {
        $mysqlPath = "C:\xampp\mysql\bin\mysql.exe"
    } elseif (Test-Path "C:\wamp64\bin\mysql\mysql8.2.12\bin\mysql.exe") {
        $mysqlPath = "C:\wamp64\bin\mysql\mysql8.2.12\bin\mysql.exe"
    }
    
    if (!$mysqlPath) {
        Write-Progress-Step "❌ MySQL não encontrado!" "Error"
        return $false
    }
    
    # Criar base de dados
    Write-Progress-Step "Criando base de dados..." "Info"
    & $mysqlPath -u root -e "CREATE DATABASE IF NOT EXISTS paula_lopes_blog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
    
    if ($LASTEXITCODE -eq 0) {
        Write-Progress-Step "✅ Base de dados criada" "Success"
    } else {
        Write-Progress-Step "❌ Erro ao criar base de dados" "Error"
        return $false
    }
    
    # Importar estrutura
    if (Test-Path "database.sql") {
        Write-Progress-Step "Importando estrutura da base de dados..." "Info"
        & $mysqlPath -u root paula_lopes_blog -e "source database.sql"
        
        if ($LASTEXITCODE -eq 0) {
            Write-Progress-Step "✅ Estrutura importada" "Success"
        } else {
            Write-Progress-Step "❌ Erro ao importar estrutura" "Error"
            return $false
        }
    } else {
        Write-Progress-Step "⚠️ Ficheiro database.sql não encontrado" "Warning"
    }
    
    return $true
}

# Função para iniciar servidores
function Start-Servers {
    Write-Progress-Step "Iniciando servidores..." "Info"
    
    if (Test-XAMPP) {
        Write-Progress-Step "Iniciando XAMPP Control Panel..." "Info"
        Start-Process "C:\xampp\xampp-control.exe"
    }
    
    if (Test-WAMP) {
        Write-Progress-Step "Iniciando WAMP Server..." "Info"
        Start-Process "C:\wamp64\wampmanager.exe"
    }
    
    Write-Progress-Step "Aguarde os servidores iniciarem..." "Warning"
    Start-Sleep -Seconds 10
}

# Função para abrir URLs
function Open-URLs {
    Write-Progress-Step "Abrindo URLs..." "Info"
    
    $urls = @(
        "http://localhost/SITE/",
        "http://localhost/SITE/blog.php",
        "http://localhost/SITE/admin.php",
        "http://localhost/phpmyadmin"
    )
    
    foreach ($url in $urls) {
        Start-Process $url
        Start-Sleep -Seconds 1
    }
    
    Write-Progress-Step "✅ URLs abertas" "Success"
}

# Script principal
Write-Host ""
Write-Host "========================================" -ForegroundColor Yellow
Write-Host "    PAULA LOPES - DEPLOY AUTOMATICO" -ForegroundColor Yellow
Write-Host "    Sistema de Blog e Newsletter" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""

# Verificar ambiente
$xamppInstalled = Test-XAMPP
$wampInstalled = Test-WAMP

Write-Progress-Step "Verificando ambiente..." "Info"
Write-Progress-Step "XAMPP: $(if ($xamppInstalled) { '✅ Instalado' } else { '❌ Não encontrado' })" "Info"
Write-Progress-Step "WAMP: $(if ($wampInstalled) { '✅ Instalado' } else { '❌ Não encontrado' })" "Info"

if (!$xamppInstalled -and !$wampInstalled) {
    Write-Progress-Step "❌ Nenhum servidor encontrado!" "Error"
    Write-Progress-Step "Instale XAMPP ou WAMP primeiro." "Error"
    exit 1
}

# Deploy baseado no target
switch ($Target.ToLower()) {
    "xampp" {
        if ($xamppInstalled) {
            Copy-SiteFiles -Destination $XAMPP_PATH
        } else {
            Write-Progress-Step "❌ XAMPP não encontrado!" "Error"
            exit 1
        }
    }
    "wamp" {
        if ($wampInstalled) {
            Copy-SiteFiles -Destination $WAMP_PATH
        } else {
            Write-Progress-Step "❌ WAMP não encontrado!" "Error"
            exit 1
        }
    }
    "both" {
        if ($xamppInstalled) {
            Copy-SiteFiles -Destination $XAMPP_PATH
        }
        if ($wampInstalled) {
            Copy-SiteFiles -Destination $WAMP_PATH
        }
    }
    default {
        Write-Progress-Step "❌ Target inválido: $Target" "Error"
        Write-Progress-Step "Use: xampp, wamp, ou both" "Error"
        exit 1
    }
}

# Configurar base de dados
if (!$SkipDatabase) {
    $dbSuccess = Setup-Database
    if (!$dbSuccess) {
        Write-Progress-Step "⚠️ Erro na configuração da base de dados" "Warning"
    }
}

# Iniciar servidores
if (!$SkipServers) {
    Start-Servers
}

# Abrir URLs
Write-Progress-Step "Deseja abrir as URLs? (s/n)" "Info"
$openUrls = Read-Host
if ($openUrls -eq "s" -or $openUrls -eq "S") {
    Open-URLs
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "    DEPLOY CONCLUIDO COM SUCESSO!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "URLs disponíveis:" -ForegroundColor Cyan
Write-Host "- Site: http://localhost/SITE/" -ForegroundColor White
Write-Host "- Blog: http://localhost/SITE/blog.php" -ForegroundColor White
Write-Host "- Admin: http://localhost/SITE/admin.php" -ForegroundColor White
Write-Host "- phpMyAdmin: http://localhost/phpmyadmin" -ForegroundColor White
Write-Host ""
Write-Host "Credenciais de admin:" -ForegroundColor Cyan
Write-Host "- Utilizador: admin" -ForegroundColor White
Write-Host "- Palavra-passe: admin123" -ForegroundColor White
Write-Host ""
