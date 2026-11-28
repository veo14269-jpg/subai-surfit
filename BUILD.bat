@echo off
chcp 65001 >nul
cd /d "%~dp0"
npm run build
if errorlevel 1 (
  echo Build falhou.
  pause
  exit /b 1
)
echo Build concluido. Arquivos prontos na pasta dist.
pause
