@echo off
chcp 65001 >nul
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Instale Node.js 22 LTS primeiro.
  pause
  exit /b 1
)
if not exist node_modules (
  call npm install
  if errorlevel 1 goto erro
)
call npx wrangler login
if errorlevel 1 goto erro
call npm run deploy
if errorlevel 1 goto erro
echo Publicacao concluida.
pause
exit /b 0
:erro
echo Ocorreu um erro. Confira a conexao e a conta Cloudflare.
pause
exit /b 1
