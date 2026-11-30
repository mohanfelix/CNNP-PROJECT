@echo off
cd /d "%~dp0"
echo Installing/checking project dependencies...
py -m pip install -r requirements.txt
if errorlevel 1 (echo Dependency installation failed. & pause & exit /b 1)
echo Starting NoC simulation...
py main.py
echo.
echo Open outputs\dashboard.html to view the dashboard.
pause
