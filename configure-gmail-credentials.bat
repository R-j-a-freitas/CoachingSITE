@echo off
echo ========================================
echo Configuracao Gmail - Paula Lopes Coaching
echo ========================================
echo.

echo Configurando credenciais do Gmail...
echo.

REM Configurar credenciais no config.php
echo Atualizando config.php...
powershell -Command "(Get-Content 'config.php') -replace 'sua_senha_aqui', 'adzt epfe lfjd zhtr' | Set-Content 'config.php'"
powershell -Command "(Get-Content 'config.php') -replace 'coachpaulalopes@gmail.com', 'coachpaulalopes@gmail.com' | Set-Content 'config.php'"

echo.
echo ✅ Configuracao concluida!
echo.
echo Credenciais configuradas:
echo - Email: coachpaulalopes@gmail.com
echo - App Password: adzt epfe lfjd zhtr
echo.
echo Agora pode testar o envio de emails em:
echo http://localhost:8000/test-smtp.php
echo.
pause


