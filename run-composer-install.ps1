# Instalação PHPMailer via Composer - Paula Lopes Coaching Educativo
# Script PowerShell para instalar PHPMailer

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Instalação PHPMailer via Composer" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Verificar se o Composer está disponível
Write-Host "Verificando se o Composer está disponível..." -ForegroundColor Yellow
try {
    $composerVersion = composer --version 2>$null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Composer encontrado!" -ForegroundColor Green
        Write-Host $composerVersion -ForegroundColor Gray
    } else {
        throw "Composer não encontrado"
    }
} catch {
    Write-Host "❌ Composer não encontrado!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Para instalar o Composer:" -ForegroundColor Yellow
    Write-Host "1. Acesse: https://getcomposer.org/download/" -ForegroundColor White
    Write-Host "2. Baixe e instale o Composer" -ForegroundColor White
    Write-Host "3. Execute este script novamente" -ForegroundColor White
    Write-Host ""
    Read-Host "Pressione Enter para sair"
    exit 1
}

Write-Host ""
Write-Host "Executando composer install..." -ForegroundColor Yellow

try {
    composer install
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ PHPMailer instalado com sucesso via Composer!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Agora pode testar o envio de emails em:" -ForegroundColor Cyan
        Write-Host "http://localhost:8000/test-phpmailer.php" -ForegroundColor White
        Write-Host ""
    } else {
        throw "Erro ao executar composer install"
    }
} catch {
    Write-Host ""
    Write-Host "❌ Erro ao executar composer install!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Tentando instalação manual..." -ForegroundColor Yellow
    Write-Host ""
    
    # Criar diretório PHPMailer
    Write-Host "Criando diretório PHPMailer..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path "PHPMailer\src" -Force | Out-Null
    
    # Baixar PHPMailer
    Write-Host "Baixando PHPMailer..." -ForegroundColor Yellow
    try {
        Invoke-WebRequest -Uri "https://github.com/PHPMailer/PHPMailer/archive/refs/heads/master.zip" -OutFile "PHPMailer.zip"
        
        if (Test-Path "PHPMailer.zip") {
            Write-Host "Extraindo PHPMailer..." -ForegroundColor Yellow
            Expand-Archive -Path "PHPMailer.zip" -DestinationPath "." -Force
            
            Write-Host "Movendo arquivos..." -ForegroundColor Yellow
            Move-Item "PHPMailer-master\src\*" "PHPMailer\src\" -Force
            
            Write-Host "Limpando arquivos temporários..." -ForegroundColor Yellow
            Remove-Item "PHPMailer-master" -Recurse -Force -ErrorAction SilentlyContinue
            Remove-Item "PHPMailer.zip" -Force -ErrorAction SilentlyContinue
            
            Write-Host "✅ PHPMailer instalado manualmente!" -ForegroundColor Green
        } else {
            throw "Erro ao baixar PHPMailer"
        }
    } catch {
        Write-Host "❌ Erro ao baixar PHPMailer!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Instalação manual falhou." -ForegroundColor Red
        Write-Host "Tente instalar o Composer e execute novamente." -ForegroundColor Yellow
    }
}

Write-Host ""
Read-Host "Pressione Enter para sair"


