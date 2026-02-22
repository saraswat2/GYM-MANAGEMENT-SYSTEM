@echo off
echo Starting Gym Management System Backend with PostgreSQL
echo.

REM Optimized memory settings for PostgreSQL
set MAVEN_OPTS=-Xmx512m -Xms256m -XX:MaxMetaspaceSize=256m -XX:MetaspaceSize=128m -XX:+UseSerialGC

REM Navigate to backend directory
cd /d "%~dp0"

echo Starting Spring Boot application...
echo Backend will be available at: http://localhost:9999
echo.

REM Run Spring Boot
call mvnw.cmd spring-boot:run

pause
