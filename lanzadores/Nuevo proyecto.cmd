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
if exist "%~dp0%NOMBRE%" start "" explorer "%~dp0%NOMBRE%"
echo.
echo  AHORA: abre la app Claude, pestana Code, nueva sesion, elige la carpeta
echo  %~dp0%NOMBRE%
echo  y escribe: tengo una idea: ...
:fin
echo.
pause