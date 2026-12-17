@echo off
echo ============================================
echo MY EMPIRE Setup Script
echo ============================================
echo.
echo STEP 1: Install dependencies...
cd /d "C:\Users\HP\AppData\Local\Claude-3p\local-agent-mode-sessions\9b060943\00000000\102bae66\outputs\MY_EMPIRE"
call npm install
if %errorlevel% neq 0 (
    echo ERROR: npm install failed.
    pause
    exit /b 1
)

echo.
echo STEP 2: Run the dev server...
call npm run dev
echo.
echo Setup complete. The app is running at http://localhost:5173
pause
