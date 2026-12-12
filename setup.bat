
@echo off
REM ============================================================
REM Fitness & Workout Progress Tracker - Windows Setup
REM ============================================================

setlocal
cd /d "%~dp0"

echo.
echo [1/4] Locating Python...

set "PY=python"

python --version
if errorlevel 1 (
    echo ERROR: Python installation not detected.
    pause
    exit /b 1
)

echo.
echo [2/4] Creating virtual environment...

if not exist ".venv\Scripts\python.exe" (
    python -m venv .venv
    if errorlevel 1 (
        echo ERROR: Failed to create virtual environment.
        pause
        exit /b 1
    )
)

echo.
echo [3/4] Installing dependencies...

call ".venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 (
    echo ERROR: Pip upgrade failed.
    pause
    exit /b 1
)

call ".venv\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 (
    echo ERROR: Dependency installation failed.
    pause
    exit /b 1
)

echo.
echo [4/4] Seeding demo database...

call ".venv\Scripts\python.exe" seed.py
if errorlevel 1 (
    echo ERROR: Database seeding failed.
    pause
    exit /b 1
)

echo.
echo ================================================
echo Setup complete! Launching Fitness Tracker...
echo ================================================
echo.

call ".venv\Scripts\python.exe" -m streamlit run app.py

pause
endlocal
