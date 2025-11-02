@echo off
title Paula Lopes - Configurar Base de Dados
color 0A

echo.
echo ========================================
echo    PAULA LOPES - CONFIGURAR BD
echo    Sistema de Blog e Newsletter
echo ========================================
echo.

echo Verificando ambiente...
echo.

REM Verificar se XAMPP esta instalado
if exist "C:\xampp\mysql\bin\mysql.exe" (
    echo ✅ MySQL do XAMPP encontrado
    set MYSQL_PATH=C:\xampp\mysql\bin\mysql.exe
    set MYSQL_USER=root
    set MYSQL_PASS=
) else if exist "C:\wamp64\bin\mysql\mysql8.2.12\bin\mysql.exe" (
    echo ✅ MySQL do WAMP encontrado
    set MYSQL_PATH=C:\wamp64\bin\mysql\mysql8.2.12\bin\mysql.exe
    set MYSQL_USER=root
    set MYSQL_PASS=
) else (
    echo ❌ MySQL nao encontrado!
    echo.
    echo Certifique-se de que:
    echo 1. XAMPP ou WAMP esta instalado
    echo 2. MySQL esta iniciado
    echo 3. Servico MySQL esta ativo
    echo.
    goto exit
)

echo.
echo ========================================
echo    CONFIGURACAO DA BASE DE DADOS
echo ========================================
echo.

echo 1. Criando base de dados...
%MYSQL_PATH% -u %MYSQL_USER% -e "CREATE DATABASE IF NOT EXISTS paula_lopes_blog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
if %errorlevel%==0 (
    echo ✅ Base de dados criada com sucesso
) else (
    echo ❌ Erro ao criar base de dados
    echo.
    echo Tentando conectar sem palavra-passe...
    %MYSQL_PATH% -u %MYSQL_USER% -e "CREATE DATABASE IF NOT EXISTS paula_lopes_blog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
    if %errorlevel%==0 (
        echo ✅ Base de dados criada com sucesso
    ) else (
        echo ❌ Erro ao criar base de dados
        goto exit
    )
)

echo.
echo 2. Verificando ficheiro database.sql...
if exist "database.sql" (
    echo ✅ Ficheiro database.sql encontrado
) else (
    echo ❌ Ficheiro database.sql nao encontrado!
    echo.
    echo Certifique-se de que o ficheiro database.sql existe
    echo na pasta atual.
    goto exit
)

echo.
echo 3. Importando estrutura da base de dados...
%MYSQL_PATH% -u %MYSQL_USER% paula_lopes_blog < database.sql
if %errorlevel%==0 (
    echo ✅ Estrutura da base de dados importada com sucesso
) else (
    echo ❌ Erro ao importar estrutura
    echo.
    echo Tentando conectar sem palavra-passe...
    %MYSQL_PATH% -u %MYSQL_USER% paula_lopes_blog < database.sql
    if %errorlevel%==0 (
        echo ✅ Estrutura da base de dados importada com sucesso
    ) else (
        echo ❌ Erro ao importar estrutura
        goto exit
    )
)

echo.
echo 4. Verificando tabelas criadas...
%MYSQL_PATH% -u %MYSQL_USER% -e "USE paula_lopes_blog; SHOW TABLES;"
if %errorlevel%==0 (
    echo ✅ Tabelas verificadas com sucesso
) else (
    echo ⚠️ Nao foi possivel verificar as tabelas
)

echo.
echo ========================================
echo    CONFIGURACAO CONCLUIDA!
echo ========================================
echo.
echo Base de dados configurada com sucesso!
echo.
echo Detalhes:
echo - Base de dados: paula_lopes_blog
echo - Utilizador: root
echo - Palavra-passe: (vazia)
echo - Host: localhost
echo.
echo Tabelas criadas:
echo - blog_articles (artigos do blog)
echo - newsletter_subscribers (subscritores)
echo - newsletter_sends (envios de newsletter)
echo - email_logs (logs de email)
echo - admin_users (utilizadores admin)
echo.

echo Deseja abrir o phpMyAdmin? (s/n)
set /p open_pma="> "
if /i "%open_pma%"=="s" (
    start http://localhost/phpmyadmin
)

echo.
echo Deseja testar a conexao? (s/n)
set /p test_conn="> "
if /i "%test_conn%"=="s" (
    echo.
    echo Testando conexao...
    %MYSQL_PATH% -u %MYSQL_USER% -e "USE paula_lopes_blog; SELECT COUNT(*) as total_tabelas FROM information_schema.tables WHERE table_schema = 'paula_lopes_blog';"
    if %errorlevel%==0 (
        echo ✅ Conexao testada com sucesso
    ) else (
        echo ❌ Erro na conexao
    )
)

goto end

:exit
echo.
echo Configuracao cancelada.
echo.

:end
echo.
echo Obrigado por usar o sistema Paula Lopes!
echo.
pause
exit
