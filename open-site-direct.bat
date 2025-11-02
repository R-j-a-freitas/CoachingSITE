@echo off
title Paula Lopes - Abrir Site
color 0A

echo.
echo ========================================
echo    PAULA LOPES - COACHING EDUCATIVO
echo    Abrindo Site
echo ========================================
echo.

echo Abrindo site no browser...
echo.

REM Tentar diferentes URLs
start http://localhost:8000/index.html
start http://localhost:8000/blog.php
start http://localhost:8000/admin.php

echo ✅ Site aberto no browser!
echo.
echo URLs disponiveis:
echo - Página Principal: http://localhost:8000/index.html
echo - Blog: http://localhost:8000/blog.php
echo - Admin: http://localhost:8000/admin.php
echo.
echo Se o site nao carregar:
echo 1. Execute start-site.bat primeiro
echo 2. Ou instale XAMPP
echo 3. Ou siga o guia quick-start.html
echo.

echo Abrindo guia de ajuda...
start quick-start.html

echo.
echo Pressione qualquer tecla para sair...
pause >nul
