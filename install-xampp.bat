@echo off
echo ========================================
echo    INSTALACAO AUTOMATICA - XAMPP
echo    Paula Lopes - Coaching Educativo
echo ========================================
echo.

echo Este script vai ajudar a instalar o XAMPP
echo e configurar o ambiente para o site.
echo.

echo 1. Abrindo pagina de download do XAMPP...
start https://www.apachefriends.org/download.html

echo.
echo 2. Aguarde o download e instale o XAMPP
echo.
echo 3. Apos a instalacao, execute este script novamente
echo    para configurar automaticamente.
echo.

echo Pressione qualquer tecla apos instalar o XAMPP...
pause >nul

echo.
echo Verificando se XAMPP foi instalado...
if exist "C:\xampp\php\php.exe" (
    echo ✅ XAMPP instalado com sucesso!
    echo.
    echo Copiando ficheiros para C:\xampp\htdocs\SITE\...
    
    if not exist "C:\xampp\htdocs\SITE" mkdir "C:\xampp\htdocs\SITE"
    
    copy "*.html" "C:\xampp\htdocs\SITE\" >nul
    copy "*.php" "C:\xampp\htdocs\SITE\" >nul
    copy "*.css" "C:\xampp\htdocs\SITE\" >nul
    copy "*.js" "C:\xampp\htdocs\SITE\" >nul
    copy "*.sql" "C:\xampp\htdocs\SITE\" >nul
    copy "*.md" "C:\xampp\htdocs\SITE\" >nul
    copy "*.bat" "C:\xampp\htdocs\SITE\" >nul
    
    if exist "Imagens" (
        xcopy "Imagens" "C:\xampp\htdocs\SITE\Imagens\" /E /I /Q >nul
    )
    
    echo ✅ Ficheiros copiados com sucesso!
    echo.
    echo ========================================
    echo    PROXIMOS PASSOS:
    echo ========================================
    echo.
    echo 1. Abrir XAMPP Control Panel
    echo 2. Iniciar Apache e MySQL
    echo 3. Abrir http://localhost/phpmyadmin
    echo 4. Criar base de dados: paula_lopes_blog
    echo 5. Importar ficheiro database.sql
    echo 6. Acessar: http://localhost/SITE/
    echo.
    echo Abrindo XAMPP Control Panel...
    start "C:\xampp\xampp-control.exe"
    
    echo.
    echo Abrindo phpMyAdmin...
    start http://localhost/phpmyadmin
    
    echo.
    echo Abrindo site...
    start http://localhost/SITE/
    
) else (
    echo ❌ XAMPP nao encontrado!
    echo.
    echo Certifique-se de que instalou o XAMPP corretamente
    echo e execute este script novamente.
)

echo.
echo Pressione qualquer tecla para sair...
pause >nul
