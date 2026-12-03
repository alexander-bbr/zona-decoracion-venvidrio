@echo off
setlocal EnableExtensions
chcp 65001 > nul
title Panel de Control - Zona de Decoración
color 0B

:: =============================================================
:: CONFIGURACIÓN DE RUTAS
:: =============================================================
set "PROJECT_DIR=%~dp0"
if "%PROJECT_DIR:~-1%"=="\" set "PROJECT_DIR=%PROJECT_DIR:~0,-1%"

:: Backend (FastAPI)
set "BACKEND_PYTHON=%PROJECT_DIR%\venv\Scripts\python.exe"
set "BACKEND_RUNNER=%PROJECT_DIR%\panel_backend_runner.py"
set "BACKEND_PORT=8000"
set "BACKEND_MARKER=PANEL_CONTROL_VENVIDRIO_BACKEND"
set "BACKEND_PID_FILE=%TEMP%\Panel_Venvidrio_Backend.pid"
set "BACKEND_STOP_FILE=%TEMP%\Panel_Venvidrio_Backend.stop"

:: Nginx (Frontend)
set "NGINX_DIR=C:\Program Files\nginx-1.31.6"
set "NGINX_EXE=%NGINX_DIR%\nginx.exe"
set "NGINX_CONF=%NGINX_DIR%\conf\nginx.conf"
set "NGINX_PID_FILE=%NGINX_DIR%\logs\nginx.pid"
set "NGINX_PORT=8067"
:: Detectar la IP local automáticamente
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    for /f "tokens=1" %%b in ("%%a") do set "LOCAL_IP=%%b"
)
set "FRONTEND_URL=http://%LOCAL_IP%:%NGINX_PORT%"
:: =============================================================

:menu
cls
echo =============================================================
echo           PANEL DE CONTROL - ZONA DE DECORACIÓN
echo =============================================================
echo.
echo  [1] Ver estado de los servicios (MySQL, Backend, Nginx)
echo  [2] Iniciar Backend y Nginx
echo  [3] Detener Backend y Nginx
echo  [4] Reiniciar Backend y Nginx
echo  [5] Abrir aplicación web en el navegador
echo  [6] Salir
echo.
echo Base de datos: XAMPP (solo monitoreo)
echo =============================================================
choice /c 123456 /n /m "Seleccione una opción: "
if errorlevel 6 goto salir
if errorlevel 5 goto abrir_web
if errorlevel 4 goto reiniciar
if errorlevel 3 goto detener
if errorlevel 2 goto iniciar
if errorlevel 1 goto estado
goto menu

:estado
cls
echo =============================================================
echo                  ESTADO DEL SISTEMA
echo =============================================================
echo.
call :mostrar_estado_bd
echo -------------------------------------------------------------
call :mostrar_estado_backend
echo -------------------------------------------------------------
call :mostrar_estado_nginx
echo =============================================================
echo.
pause
goto menu

:iniciar
cls
echo =============================================================
echo                  INICIAR APLICACIÓN
echo =============================================================
echo.
call :iniciar_servicios
if errorlevel 1 (
    echo.
    echo Inicio incompleto. Revisa los mensajes.
) else (
    echo.
    echo Backend y Nginx están activos.
)
echo.
pause
goto menu

:detener
cls
echo =============================================================
echo                  DETENER APLICACIÓN
echo =============================================================
echo.
call :detener_servicios
if errorlevel 1 (
    echo.
    echo No se pudieron detener todos los procesos.
) else (
    echo.
    echo Backend y Nginx detenidos.
)
echo.
pause
goto menu

:reiniciar
cls
echo =============================================================
echo                 REINICIAR APLICACIÓN
echo =============================================================
echo.
call :detener_servicios
if errorlevel 1 (
    echo Reinicio cancelado.
    pause
    goto menu
)
echo.
echo Esperando a que se liberen los puertos...
timeout /t 2 /nobreak > nul
call :iniciar_servicios
echo.
pause
goto menu

:abrir_web
start "" "%FRONTEND_URL%"
goto menu

:salir
exit /b 0


:: --- LÓGICA DE SERVICIOS ---
:iniciar_servicios
set "START_FAILED=0"
call :iniciar_backend
if errorlevel 1 set "START_FAILED=1"
call :iniciar_nginx
if errorlevel 1 set "START_FAILED=1"
if "%START_FAILED%"=="1" exit /b 1
exit /b 0

:detener_servicios
set "STOP_FAILED=0"
call :detener_nginx
if errorlevel 1 set "STOP_FAILED=1"
call :detener_backend
if errorlevel 1 set "STOP_FAILED=1"
if "%STOP_FAILED%"=="1" exit /b 1
exit /b 0

:: --- BACKEND ---
:iniciar_backend
call :get_backend_pid
if defined BACKEND_PID (
    echo Backend ya está en ejecución con PID %BACKEND_PID%.
    exit /b 0
)
echo Iniciando FastAPI con el entorno virtual...
if exist "%BACKEND_STOP_FILE%" del "%BACKEND_STOP_FILE%" > nul 2>&1
start "FastAPI Backend - Venvidrio" /D "%PROJECT_DIR%" "%BACKEND_PYTHON%" "%BACKEND_RUNNER%" --panel-marker "%BACKEND_MARKER%" --port %BACKEND_PORT% --stop-file "%BACKEND_STOP_FILE%"

set "WAIT_COUNT=0"
:espera_backend
call :get_backend_pid
if defined BACKEND_PID (
    echo Backend listo: PID %BACKEND_PID%, puerto %BACKEND_PORT%.
    exit /b 0
)
if %WAIT_COUNT% GEQ 10 goto backend_fallido
timeout /t 1 /nobreak > nul
set /a WAIT_COUNT+=1
goto espera_backend

:backend_fallido
echo ERROR: No se confirmó el backend después de 10 segundos.
exit /b 1

:detener_backend
call :get_backend_pid
if not defined BACKEND_PID (
    echo Backend ya estaba detenido.
    exit /b 0
)
echo Solicitando cierre ordenado del backend (PID %BACKEND_PID%)...
type nul > "%BACKEND_STOP_FILE%"
set "WAIT_COUNT=0"
:espera_detener_backend
call :get_backend_pid
if not defined BACKEND_PID (
    if exist "%BACKEND_STOP_FILE%" del "%BACKEND_STOP_FILE%" > nul 2>&1
    echo Backend detenido.
    exit /b 0
)
if %WAIT_COUNT% GEQ 10 goto forzar_backend
timeout /t 1 /nobreak > nul
set /a WAIT_COUNT+=1
goto espera_detener_backend

:forzar_backend
echo El backend no se cerró en 10 segundos.
choice /c SN /n /m "¿Forzar el cierre del backend? [S/N]: "
if errorlevel 2 exit /b 1
taskkill /f /t /pid %BACKEND_PID% > nul 2>&1
if exist "%BACKEND_STOP_FILE%" del "%BACKEND_STOP_FILE%" > nul 2>&1
echo Backend forzado a cerrar.
exit /b 0

:get_backend_pid
set "BACKEND_PID="
if exist "%BACKEND_PID_FILE%" (
    findstr /r /x "[0-9][0-9]*" "%BACKEND_PID_FILE%" > nul
    if not errorlevel 1 set /p BACKEND_PID=<"%BACKEND_PID_FILE%"
)
if defined BACKEND_PID (
    wmic process where "ProcessId=%BACKEND_PID%" get CommandLine /value 2> nul | findstr /i /c:"%BACKEND_MARKER%" > nul
    if errorlevel 1 set "BACKEND_PID="
)
if not defined BACKEND_PID (
    for /f "tokens=2 delims==" %%P in ('wmic process where "name='python.exe' and CommandLine like '%%%BACKEND_MARKER%%%'" get ProcessId /value 2^>nul ^| find "="') do if not defined BACKEND_PID set "BACKEND_PID=%%P"
)
if defined BACKEND_PID > "%BACKEND_PID_FILE%" echo %BACKEND_PID%
if not defined BACKEND_PID if exist "%BACKEND_PID_FILE%" del "%BACKEND_PID_FILE%" > nul 2>&1
exit /b 0

:: --- NGINX ---
:iniciar_nginx
call :get_nginx_pid
if defined NGINX_PID (
    echo Nginx ya está en ejecución con PID %NGINX_PID%.
    exit /b 0
)

echo Iniciando Nginx desde "%NGINX_DIR%"...
start "Nginx - Venvidrio" /D "%NGINX_DIR%" "%NGINX_EXE%" -p "%NGINX_DIR%/" -c "conf/nginx.conf"
timeout /t 2 /nobreak > nul
call :get_nginx_pid
if defined NGINX_PID (
    echo Nginx listo: PID %NGINX_PID%, puerto %NGINX_PORT%.
    exit /b 0
)
echo ERROR: No se pudo iniciar Nginx. Revisa "%NGINX_DIR%\logs\error.log".
exit /b 1

:detener_nginx
call :get_nginx_pid
if not defined NGINX_PID goto nginx_no_identificado

echo Solicitando apagado ordenado de Nginx (PID %NGINX_PID%)...
"%NGINX_EXE%" -p "%NGINX_DIR%/" -c "conf/nginx.conf" -s quit > nul 2>&1
set "WAIT_COUNT=0"
:espera_detener_nginx
call :get_nginx_pid
if not defined NGINX_PID (
    echo Nginx detenido.
    exit /b 0
)
if %WAIT_COUNT% GEQ 10 goto nginx_no_se_detuvo
timeout /t 1 /nobreak > nul
set /a WAIT_COUNT+=1
goto espera_detener_nginx

:nginx_no_se_detuvo
echo ERROR: Nginx sigue activo.
exit /b 1

:nginx_no_identificado
echo Nginx ya estaba detenido.
exit /b 0

:get_nginx_pid
set "NGINX_PID="
set "NGINX_PID_FILE_STATE=missing"
if not exist "%NGINX_PID_FILE%" exit /b 0

set "NGINX_PID_FILE_STATE=invalid"
findstr /r /x "[0-9][0-9]*" "%NGINX_PID_FILE%" > nul
if errorlevel 1 (
    del "%NGINX_PID_FILE%" > nul 2>&1
    set "NGINX_PID_FILE_STATE=missing"
    exit /b 0
)

set /p NGINX_PID=<"%NGINX_PID_FILE%"
set "NGINX_PID_FILE_STATE=unverified"
wmic process where "ProcessId=%NGINX_PID%" get ExecutablePath /value 2> nul | findstr /i /c:"%NGINX_EXE%" > nul
if errorlevel 1 (
    :: Si el proceso no existe, borramos el archivo PID fantasma automáticamente
    set "NGINX_PID="
    set "NGINX_PID_FILE_STATE=missing"
    del "%NGINX_PID_FILE%" > nul 2>&1
    exit /b 0
)
set "NGINX_PID_FILE_STATE=valid"
exit /b 0

:: --- ESTADOS ---
:mostrar_estado_bd
echo [1] BASE DE DATOS (XAMPP - MySQL)
tasklist /FI "IMAGENAME eq mysqld.exe" 2>NUL | find /I "mysqld.exe" >NUL
if errorlevel 1 (
    echo      Estado          : [ DETENIDO ]
) else (
    echo      Estado          : [ EN EJECUCIÓN ]
)
exit /b 0

:mostrar_estado_backend
echo [2] BACKEND API (FastAPI)
call :get_backend_pid
if defined BACKEND_PID (
    echo      Estado          : [ ACTIVO ]
    echo      PID             : %BACKEND_PID%
    echo      URL local       : http://127.0.0.1:%BACKEND_PORT%
) else (
    echo      Estado          : [ DETENIDO ]
)
exit /b 0

:mostrar_estado_nginx
echo [3] SERVIDOR WEB (Nginx)
call :get_nginx_pid
if defined NGINX_PID (
    echo      Estado          : [ ACTIVO ]
    echo      PID             : %NGINX_PID%
    echo      URL local       : %FRONTEND_URL%
) else (
    echo      Estado          : [ DETENIDO ]
    if not "%NGINX_PID_FILE_STATE%"=="missing" echo      Advertencia     : PID no verificado.
)
exit /b 0