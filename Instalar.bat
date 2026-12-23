@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 65001 >nul
cd /d "%~dp0"
title Instalar - Lab Agile Planning
set "LOG=%~dp0instalacion.log"
set "FALLO=0"
echo ==== Lab Agile Planning ==== > "%LOG%"
echo Fecha: %date% %time% >> "%LOG%"
ver >> "%LOG%"
echo.
echo  ============================================
echo   Instalador de Lab Agile Planning
echo   (no necesitas tener nada instalado antes)
echo  ============================================
echo.
goto :main

:refrescar
for /f "usebackq delims=" %%P in (`powershell -NoProfile -Command "[Environment]::GetEnvironmentVariable('Path','Machine')+';'+[Environment]::GetEnvironmentVariable('Path','User')"`) do set "PATH=%%P;%PATH%"
exit /b 0

:winget
rem uso: call :winget IdDelPaquete Nombre
where winget >nul 2>&1
if errorlevel 1 (
  echo [!] No se encontro winget ^(Windows 10/11 con "Instalador de aplicacion"^). Instala %2 a mano y vuelve a ejecutar.
  echo winget no disponible, falta %2 >> "%LOG%"
  set "FALLO=1"
  exit /b 1
)
echo  - Instalando %2 con winget ^(puede tardar unos minutos^)...
winget install -e --id %1 --silent --accept-package-agreements --accept-source-agreements >> "%LOG%" 2>&1
call :refrescar
exit /b 0

:main

rem ---------- Acceso directo ----------
rem (sin acceso directo)
if not defined INSTALAR_PRUEBA start "" "README.md"
echo.
echo  ============================================
echo   LISTO. Documentacion abierta.
echo  ============================================
echo.
echo Instalacion terminada correctamente >> "%LOG%"
if not defined INSTALAR_PRUEBA pause
exit /b 0

:error
echo.
echo  [X] Algo fallo. Se copio un diagnostico al portapapeles:
echo      pegalo en el chat para que te ayuden.
(
  echo DIAGNOSTICO - Instalar Lab Agile Planning
  echo Version del instalador: 1.0
  type "%LOG%"
) | clip
echo  Detalle completo en: %LOG%
if not defined INSTALAR_PRUEBA pause
exit /b 1
