@echo off
echo ============================================================
echo   ULTRA-MINIMAL MEMORY MODE - Last Resort
echo ============================================================
echo.
echo This uses the absolute minimum settings possible.
echo If this fails, you MUST increase Windows virtual memory.
echo.

REM Absolute minimum - disable almost everything
set MAVEN_OPTS=-Xmx384m -Xms256m -XX:MaxMetaspaceSize=384m -XX:MetaspaceSize=256m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Dspring.main.lazy-initialization=true -XX:+DisableExplicitGC -Dspring.jmx.enabled=false -XX:+UseStringDeduplication -XX:ReservedCodeCacheSize=32m -Djava.awt.headless=true -Dfile.encoding=UTF-8

REM Navigate to backend directory
cd /d "%~dp0"

echo Starting with 384MB Metaspace...
echo.

REM Run Spring Boot
call mvnw.cmd spring-boot:run

echo.
echo ============================================================
if %errorlevel% neq 0 (
    echo FAILED: Metaspace OutOfMemoryError
    echo.
    echo YOUR SYSTEM NEEDS MORE VIRTUAL MEMORY
    echo.
    echo SOLUTION ^(2 minutes^):
    echo 1. Press Win + R
    echo 2. Type: sysdm.cpl
    echo 3. Advanced -^> Performance Settings -^> Advanced -^> Virtual Memory -^> Change
    echo 4. Uncheck "Automatically manage"
    echo 5. Select C: drive
    echo 6. Custom size: Initial 2048, Maximum 4096
    echo 7. Click SET -^> OK -^> RESTART COMPUTER
    echo.
    echo See: START_HERE.md for step-by-step guide
) else (
    echo SUCCESS! Application started.
    echo Access at: http://localhost:9999
)
echo ============================================================
pause
