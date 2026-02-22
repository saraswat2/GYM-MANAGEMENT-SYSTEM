@echo off
echo Starting Gym Management System Backend with H2 Database
echo.
echo No PostgreSQL installation required!
echo Database will be saved to: ./data/gymdb
echo.

REM Optimized memory settings
set MAVEN_OPTS=-Xmx512m -Xms256m -XX:MaxMetaspaceSize=256m -XX:MetaspaceSize=128m -XX:+UseSerialGC

REM Navigate to backend directory
cd /d "%~dp0"

echo Starting Spring Boot application with H2 profile...
echo Backend will be available at: http://localhost:9999
echo H2 Console: http://localhost:9999/h2-console
echo.

REM Run Spring Boot with H2 profile
call mvnw.cmd spring-boot:run -Dspring-boot.run.profiles=h2

pause
