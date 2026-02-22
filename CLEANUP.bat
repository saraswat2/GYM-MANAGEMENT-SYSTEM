@echo off
echo ========================================
echo    GYM MANAGEMENT SYSTEM CLEANUP
echo ========================================
echo.
echo This will remove:
echo   - Error log files (hs_err_pid*.log, replay_pid*.log)
echo   - Build artifacts (target folder)
echo.
echo Press Ctrl+C to cancel, or
pause

cd /d "C:\Users\shakti singh\OneDrive\Desktop\Gym\Gym-Management-System\gym-backend"

echo.
echo [1/3] Removing error log files...
del /Q hs_err_pid*.log 2>nul
del /Q replay_pid*.log 2>nul
echo Done!

echo.
echo [2/3] Removing backend build artifacts (target folder)...
if exist target (
    rmdir /S /Q target
    echo Done!
) else (
    echo Target folder not found, skipping...
)

echo.
echo [3/3] Cleanup complete!
echo.
echo Storage freed up. You can rebuild by running:
echo   mvn clean package
echo.

pause
