@echo off
setlocal
cd /d "%~dp0"

echo ==================================================
echo   DisasterGuard AI - Working Prototype Launcher
echo ==================================================

REM Locate Python
set "PY_CMD=python"
if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
)

REM Add portable Node.js if present
if exist "%LOCALAPPDATA%\Programs\nodejs\node.exe" (
    set "PATH=%LOCALAPPDATA%\Programs\nodejs;%PATH%"
)

REM Setup backend venv if missing
if not exist "backend\.venv\Scripts\python.exe" (
    echo [1/4] Creating Python virtual environment...
    "%PY_CMD%" -m venv backend\.venv
)

echo [2/4] Ensuring backend dependencies are installed...
backend\.venv\Scripts\python.exe -m pip install -q -r backend\requirements.txt

REM Ensure backend .env exists
if not exist "backend\.env" (
    if exist "backend\.env.example" (
        copy /Y "backend\.env.example" "backend\.env" >nul
    )
)

REM Setup frontend node_modules if missing
if not exist "frontend\node_modules" (
    echo [3/4] Installing frontend dependencies...
    pushd frontend
    call npm install
    popd
) else (
    echo [3/4] Frontend dependencies already installed.
)

echo [4/4] Starting DisasterGuard AI Backend (port 8000) and Frontend (port 5173)...
start "DisasterGuard AI Backend" cmd /k "cd /d "%~dp0backend" && .venv\Scripts\python.exe -m uvicorn app.main:app --host 127.0.0.1 --port 8000"
timeout /t 3 /nobreak >nul
start "DisasterGuard AI Frontend" cmd /k "cd /d "%~dp0frontend" && set PATH=%LOCALAPPDATA%\Programs\nodejs;%PATH% && npm run dev"
timeout /t 3 /nobreak >nul

echo Opening http://localhost:5173/ in your browser...
start "" "http://localhost:5173/"
echo Prototype is running! Close the two server windows to stop.
