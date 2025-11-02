@echo off
title Paula Lopes - Abrir Site
color 0A

echo.
echo ========================================
echo    PAULA LOPES - COACHING EDUCATIVO
echo    Abrindo Site
echo ========================================
echo.

echo Tentando abrir o site...
echo.

REM Tentar abrir site local
start http://localhost:8000/index.html
start http://localhost/SITE/index.html
start http://127.0.0.1:8000/index.html

echo ✅ Site aberto no browser!
echo.
echo Se o site nao carregar:
echo 1. Execute run-site-simple.bat primeiro
echo 2. Ou instale XAMPP/WAMP
echo 3. Ou siga o guia quick-start.html
echo.

echo Abrindo guia de ajuda...
start quick-start.html

echo.
echo Pressione qualquer tecla para sair...
pause >nul
