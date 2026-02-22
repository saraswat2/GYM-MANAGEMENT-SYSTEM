@echo off
echo Starting Gym Management System Backend - Optimized for Low Memory
echo.
echo IMPORTANT: If this fails, you MUST increase Windows virtual memory!
echo See MEMORY_FIX.md for instructions.
echo.

REM Increased Metaspace (Spring Boot needs ~196MB for class loading)
REM Heap reduced to compensate, lazy init enabled
set MAVEN_OPTS=-Xmx196m -Xms128m -XX:MaxMetaspaceSize=196m -XX:MetaspaceSize=128m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Dspring.main.lazy-initialization=true -XX:+DisableExplicitGC -Dspring.jmx.enabled=false

REM Navigate to backend directory
cd /d "%~dp0"

REM Run Spring Boot
call mvnw.cmd spring-boot:run

echo.
echo ============================================================
echo If you see "OutOfMemoryError: Metaspace", your Windows 
echo paging file is TOO SMALL. Follow these steps:
echo.
echo 1. Search "Advanced system settings" in Windows
echo 2. Performance Settings -^> Advanced -^> Virtual Memory
echo 3. Set Initial: 2048 MB, Maximum: 4096 MB
echo 4. Restart your computer
echo 5. Try running this again
echo ============================================================
pause
