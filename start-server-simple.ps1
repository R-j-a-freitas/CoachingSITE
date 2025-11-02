# Paula Lopes - Coaching Educativo
# Script PowerShell Simples
# Sistema de Blog e Newsletter

Clear-Host

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "    PAULA LOPES - COACHING EDUCATIVO" -ForegroundColor Green
Write-Host "    Sistema de Blog e Newsletter" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

function Show-Menu {
    Write-Host ""
    Write-Host "[1] Verificar XAMPP" -ForegroundColor Cyan
    Write-Host "[2] Verificar WAMP" -ForegroundColor Cyan
    Write-Host "[3] Iniciar servidor PHP" -ForegroundColor Cyan
    Write-Host "[4] Abrir guia" -ForegroundColor Cyan
    Write-Host "[5] Abrir site" -ForegroundColor Cyan
    Write-Host "[6] Sair" -ForegroundColor Cyan
    Write-Host ""
    $choice = Read-Host "Escolha (1-6)"
    return $choice
}

function Check-XAMPP {
    Write-Host ""
    Write-Host "Verificando XAMPP..." -ForegroundColor Yellow
    
    if (Test-Path "C:\xampp\php\php.exe") {
        Write-Host "✅ XAMPP encontrado!" -ForegroundColor Green
        Write-Host "Para usar:"
        Write-Host "1. Abrir XAMPP Control Panel"
        Write-Host "2. Iniciar Apache e MySQL"
        Write-Host "3. Copiar ficheiros para C:\xampp\htdocs\SITE\"
        Write-Host "4. Acessar http://localhost/SITE/"
        
        $open = Read-Host "Abrir XAMPP Control Panel? (s/n)"
        if ($open -eq "s") {
            Start-Process "C:\xampp\xampp-control.exe"
        }
    } else {
        Write-Host "❌ XAMPP nao encontrado!" -ForegroundColor Red
        Write-Host "Download: https://www.apachefriends.org/download.html"
    }
}

function Check-WAMP {
    Write-Host ""
    Write-Host "Verificando WAMP..." -ForegroundColor Yellow
    
    if (Test-Path "C:\wamp64\bin\php\php8.2.12\php.exe") {
        Write-Host "✅ WAMP encontrado!" -ForegroundColor Green
        Write-Host "Para usar:"
        Write-Host "1. Abrir WAMP Server"
        Write-Host "2. Copiar ficheiros para C:\wamp64\www\SITE\"
        Write-Host "3. Acessar http://localhost/SITE/"
        
        $open = Read-Host "Abrir WAMP Server? (s/n)"
        if ($open -eq "s") {
            Start-Process "C:\wamp64\wampmanager.exe"
        }
    } else {
        Write-Host "❌ WAMP nao encontrado!" -ForegroundColor Red
        Write-Host "Download: https://www.wampserver.com/"
    }
}

function Start-PHPServer {
    Write-Host ""
    Write-Host "Iniciando servidor PHP..." -ForegroundColor Yellow
    
    # Tentar XAMPP
    if (Test-Path "C:\xampp\php\php.exe") {
        Write-Host "✅ Iniciando com XAMPP..." -ForegroundColor Green
        Write-Host "URL: http://localhost:8000"
        Write-Host "Para parar: Ctrl+C"
        Write-Host ""
        
        Set-Location "C:\Users\ccpadmin\Documents\SITE"
        & "C:\xampp\php\php.exe" -S localhost:8000
        return
    }
    
    # Tentar WAMP
    if (Test-Path "C:\wamp64\bin\php\php8.2.12\php.exe") {
        Write-Host "✅ Iniciando com WAMP..." -ForegroundColor Green
        Write-Host "URL: http://localhost:8000"
        Write-Host "Para parar: Ctrl+C"
        Write-Host ""
        
        Set-Location "C:\Users\ccpadmin\Documents\SITE"
        & "C:\wamp64\bin\php\php8.2.12\php.exe" -S localhost:8000
        return
    }
    
    # Tentar PHP no PATH
    try {
        Set-Location "C:\Users\ccpadmin\Documents\SITE"
        & php -S localhost:8000
    } catch {
        Write-Host "❌ PHP nao encontrado!" -ForegroundColor Red
        Write-Host "Instale XAMPP ou WAMP para continuar."
    }
}

function Open-Guide {
    Write-Host ""
    Write-Host "Abrindo guia..." -ForegroundColor Yellow
    Start-Process "quick-start.html"
}

function Open-Site {
    Write-Host ""
    Write-Host "Abrindo site..." -ForegroundColor Yellow
    Start-Process "http://localhost:8000/index.html"
    Start-Process "http://localhost/SITE/index.html"
}

# Loop principal
$continue = $true
while ($continue) {
    $choice = Show-Menu
    
    switch ($choice) {
        "1" { Check-XAMPP }
        "2" { Check-WAMP }
        "3" { Start-PHPServer }
        "4" { Open-Guide }
        "5" { Open-Site }
        "6" { 
            Write-Host ""
            Write-Host "Obrigado por usar o sistema Paula Lopes!" -ForegroundColor Green
            $continue = $false
        }
        default { 
            Write-Host "Opcao invalida!" -ForegroundColor Red
        }
    }
    
    if ($continue -and $choice -ne "6") {
        Write-Host ""
        Write-Host "Pressione Enter para continuar..."
        Read-Host
    }
}
