# Paula Lopes - Coaching Educativo
# Script PowerShell para iniciar servidor
# Sistema de Blog e Newsletter

# Configurar título e cores
$Host.UI.RawUI.WindowTitle = "Paula Lopes - Servidor Local"
$Host.UI.RawUI.BackgroundColor = "Black"
$Host.UI.RawUI.ForegroundColor = "Green"
Clear-Host

Write-Host ""
Write-Host " ██████╗  █████╗ ██╗   ██╗██╗      █████╗     ██╗      ██████╗ ██████╗ ██████╗ ███████╗" -ForegroundColor Green
Write-Host " ██╔══██╗██╔══██╗██║   ██║██║     ██╔══██╗    ██║     ██╔═══██╗██╔══██╗██╔══██╗██╔════╝" -ForegroundColor Green
Write-Host " ██████╔╝███████║██║   ██║██║     ███████║    ██║     ██║   ██║██████╔╝██║  ██║█████╗  " -ForegroundColor Green
Write-Host " ██╔═══╝ ██╔══██║██║   ██║██║     ██╔══██║    ██║     ██║   ██║██╔═══╝ ██║  ██║██╔══╝  " -ForegroundColor Green
Write-Host " ██║     ██║  ██║╚██████╔╝███████╗██║  ██║    ███████╗╚██████╔╝██║     ██████╔╝███████╗" -ForegroundColor Green
Write-Host " ╚═╝     ╚═╝  ╚═╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝    ╚══════╝ ╚═════╝ ╚═╝     ╚═════╝ ╚══════╝" -ForegroundColor Green
Write-Host ""
Write-Host "                    ███████╗██╗████████╗███████╗" -ForegroundColor Green
Write-Host "                    ██╔════╝██║╚══██╔══╝██╔════╝" -ForegroundColor Green
Write-Host "                    ███████╗██║   ██║   █████╗  " -ForegroundColor Green
Write-Host "                    ╚════██║██║   ██║   ██╔══╝  " -ForegroundColor Green
Write-Host "                    ███████║██║   ██║   ███████╗" -ForegroundColor Green
Write-Host "                    ╚══════╝╚═╝   ╚═╝   ╚══════╝" -ForegroundColor Green
Write-Host ""
Write-Host "========================================" -ForegroundColor Yellow
Write-Host "    COACHING EDUCATIVO - BLOG E NEWSLETTER" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""

function Show-Menu {
    Write-Host ""
    Write-Host "[1] Verificar se XAMPP esta instalado" -ForegroundColor Cyan
    Write-Host "[2] Verificar se WAMP esta instalado" -ForegroundColor Cyan
    Write-Host "[3] Tentar iniciar servidor PHP" -ForegroundColor Cyan
    Write-Host "[4] Abrir guia de instalacao" -ForegroundColor Cyan
    Write-Host "[5] Abrir site (se disponivel)" -ForegroundColor Cyan
    Write-Host "[6] Sair" -ForegroundColor Cyan
    Write-Host ""
    $choice = Read-Host "Escolha uma opcao (1-6)"
    return $choice
}

function Check-XAMPP {
    Write-Host ""
    Write-Host "Verificando XAMPP..." -ForegroundColor Yellow
    
    if (Test-Path "C:\xampp\php\php.exe") {
        Write-Host "✅ XAMPP encontrado em C:\xampp\" -ForegroundColor Green
        Write-Host ""
        Write-Host "Para usar o XAMPP:" -ForegroundColor Cyan
        Write-Host "1. Abrir XAMPP Control Panel" -ForegroundColor White
        Write-Host "2. Iniciar Apache e MySQL" -ForegroundColor White
        Write-Host "3. Copiar ficheiros para C:\xampp\htdocs\SITE\" -ForegroundColor White
        Write-Host "4. Acessar http://localhost/SITE/" -ForegroundColor White
        Write-Host ""
        
        $open = Read-Host "Deseja abrir o XAMPP Control Panel? (s/n)"
        if ($open -eq "s" -or $open -eq "S") {
            Start-Process "C:\xampp\xampp-control.exe"
        }
    } else {
        Write-Host "❌ XAMPP nao encontrado!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Para instalar XAMPP:" -ForegroundColor Cyan
        Write-Host "1. Download: https://www.apachefriends.org/download.html" -ForegroundColor White
        Write-Host "2. Instalar e executar" -ForegroundColor White
        Write-Host "3. Executar este script novamente" -ForegroundColor White
    }
}

function Check-WAMP {
    Write-Host ""
    Write-Host "Verificando WAMP..." -ForegroundColor Yellow
    
    if (Test-Path "C:\wamp64\bin\php\php8.2.12\php.exe") {
        Write-Host "✅ WAMP encontrado em C:\wamp64\" -ForegroundColor Green
        Write-Host ""
        Write-Host "Para usar o WAMP:" -ForegroundColor Cyan
        Write-Host "1. Abrir WAMP Server" -ForegroundColor White
        Write-Host "2. Copiar ficheiros para C:\wamp64\www\SITE\" -ForegroundColor White
        Write-Host "3. Acessar http://localhost/SITE/" -ForegroundColor White
        Write-Host ""
        
        $open = Read-Host "Deseja abrir o WAMP Server? (s/n)"
        if ($open -eq "s" -or $open -eq "S") {
            Start-Process "C:\wamp64\wampmanager.exe"
        }
    } else {
        Write-Host "❌ WAMP nao encontrado!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Para instalar WAMP:" -ForegroundColor Cyan
        Write-Host "1. Download: https://www.wampserver.com/" -ForegroundColor White
        Write-Host "2. Instalar e executar" -ForegroundColor White
        Write-Host "3. Executar este script novamente" -ForegroundColor White
    }
}

function Start-PHPServer {
    Write-Host ""
    Write-Host "Tentando iniciar servidor PHP..." -ForegroundColor Yellow
    Write-Host ""
    
    # Tentar XAMPP
    if (Test-Path "C:\xampp\php\php.exe") {
        Write-Host "✅ Iniciando com XAMPP..." -ForegroundColor Green
        Write-Host "URL: http://localhost:8000" -ForegroundColor Cyan
        Write-Host "Para parar: Ctrl+C" -ForegroundColor Yellow
        Write-Host ""
        
        Set-Location "C:\Users\ccpadmin\Documents\SITE"
        & "C:\xampp\php\php.exe" -S localhost:8000
        return
    }
    
    # Tentar WAMP
    if (Test-Path "C:\wamp64\bin\php\php8.2.12\php.exe") {
        Write-Host "✅ Iniciando com WAMP..." -ForegroundColor Green
        Write-Host "URL: http://localhost:8000" -ForegroundColor Cyan
        Write-Host "Para parar: Ctrl+C" -ForegroundColor Yellow
        Write-Host ""
        
        Set-Location "C:\Users\ccpadmin\Documents\SITE"
        & "C:\wamp64\bin\php\php8.2.12\php.exe" -S localhost:8000
        return
    }
    
    # Tentar PHP no PATH
    try {
        Set-Location "C:\Users\ccpadmin\Documents\SITE"
        & php -S localhost:8000
        Write-Host "✅ Servidor iniciado com sucesso!" -ForegroundColor Green
        Write-Host "URL: http://localhost:8000" -ForegroundColor Cyan
        Write-Host "Para parar: Ctrl+C" -ForegroundColor Yellow
    } catch {
        Write-Host "❌ PHP nao encontrado!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Instale XAMPP ou WAMP para continuar." -ForegroundColor Yellow
    }
}

function Open-Guide {
    Write-Host ""
    Write-Host "Abrindo guia de instalacao..." -ForegroundColor Yellow
    Start-Process "quick-start.html"
}

function Open-Site {
    Write-Host ""
    Write-Host "Tentando abrir o site..." -ForegroundColor Yellow
    Start-Process "http://localhost:8000/index.html"
    Start-Process "http://localhost/SITE/index.html"
}

# Loop principal
do {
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
            Write-Host ""
            break
        }
        default { 
            Write-Host "Opcao invalida! Tente novamente." -ForegroundColor Red
        }
    }
    
    if ($choice -ne "6") {
        Write-Host ""
        Write-Host "Pressione qualquer tecla para continuar..." -ForegroundColor Yellow
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    }
} while ($choice -ne "6")
