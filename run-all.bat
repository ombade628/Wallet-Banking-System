@echo off
title JavaBank Launcher
color 0B

echo ========================================
echo   Starting JavaBank Full Stack App
echo ========================================
echo.

REM --- Check if .env exists in the root ---
if not exist .env (
    echo [ERROR] .env file not found in this folder!
    echo Please create it with your database credentials.
    pause
    exit /b
)

REM --- Check if Node.js is installed ---
where node >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Node.js is not installed!
    echo.
    echo Please install Node.js from https://nodejs.org/
    echo After installing, close this window and run the script again.
    pause
    exit /b
)

REM --- Check if Frontend dependencies are installed ---
if not exist javabank-frontend\node_modules (
    echo [INFO] node_modules not found in frontend. Running npm install...
    echo This may take a few minutes on the first run.
    pushd javabank-frontend
    call npm install
    popd
    echo [INFO] Frontend dependencies installed successfully.
) else (
    echo [INFO] Frontend dependencies already installed.
)

REM --- Start Backend ---
echo.
echo [1/2] Starting Spring Boot Backend in a new window...
start "JavaBank Backend" cmd /k "cd Wallet-Banking-System && for /f "usebackq tokens=1,* delims==" %%A in (..\.env) do (set "%%A=%%B") && mvnw.cmd spring-boot:run"

REM Give the backend 15 seconds to start before booting the frontend
echo Waiting 15 seconds for backend to initialize...
timeout /t 15 /nobreak >nul

REM --- Start Frontend ---
echo [2/2] Starting React Frontend in a new window...
start "JavaBank Frontend" cmd /k "cd javabank-frontend && npm run dev"

echo.
echo ========================================
echo   Both services are launching!
echo   Backend: http://localhost:8080
echo   Frontend: http://localhost:3000
echo ========================================
echo.

REM --- Automatically open the browser after a short delay ---
echo Opening browser in 5 seconds...
timeout /t 5 /nobreak >nul
start http://localhost:3000

echo Done! You can close this launcher window.
pause