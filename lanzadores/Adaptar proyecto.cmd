@echo off
rem Doble clic: adapta al formato estandar un proyecto que copiaste en esta carpeta.
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0mi-config-claude\adaptar.ps1"
echo.
pause