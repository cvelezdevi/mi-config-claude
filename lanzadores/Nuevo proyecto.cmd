@echo off
rem Doble clic: crea un proyecto nuevo en esta carpeta con su cerebro (docs/).
cd /d "%~dp0"
echo.
echo  CREAR PROYECTO NUEVO
echo  Escribe el nombre sin espacios ni tildes. Ejemplos: mi-app, tienda-online
echo.
set /p NOMBRE=Nombre del proyecto: 
if "%NOMBRE%"=="" goto fin
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0mi-config-claude\nuevo-proyecto.ps1" -Nombre "%NOMBRE%"
if not exist "%~dp0%NOMBRE%\docs\00-Inicio.md" goto fin
<nul set /p "=completa el proyecto" | clip
start "" explorer "%~dp0%NOMBRE%"
echo.
echo  AHORA:
echo   1. Abre la app Claude, pestana Code, nueva sesion.
echo   2. Elige la carpeta: %~dp0%NOMBRE%
echo   3. Pega con Ctrl+V (ya copie "completa el proyecto") y pulsa Enter.
echo      Claude te hace las preguntas con opciones y llena todo.
:fin
echo.
pause