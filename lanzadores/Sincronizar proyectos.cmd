@echo off
rem Doble clic: actualiza las fichas de todos los proyectos en el segundo cerebro.
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0mi-config-claude\sincronizar-proyectos.ps1"
echo.
pause