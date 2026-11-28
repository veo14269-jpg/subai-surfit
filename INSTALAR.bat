@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo =====================================
echo       SUBAI SURFIT - INSTALADOR
echo =====================================
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js nao encontrado. Instale Node.js 22 LTS e tente novamente.
  pause
  exit /b 1
)
npm install
if errorlevel 1 (
  echo Falha ao instalar as dependencias.
  pause
  exit /b 1
)
echo Instalacao concluida!
pause
