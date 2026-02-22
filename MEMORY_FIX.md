# Memory Issue Fix - Windows Virtual Memory

## Problem
The application fails to start with error:
```
The paging file is too small for this operation to complete
There is insufficient memory for the Java Runtime Environment to continue
```

## Solution 1: Increase Windows Virtual Memory (Recommended)

### Steps:
1. **Open System Properties**
   - Press `Windows + Pause/Break` OR
   - Right-click "This PC" → Properties → Advanced system settings

2. **Access Virtual Memory Settings**
   - Click "Advanced" tab
   - Under "Performance", click "Settings..."
   - Click "Advanced" tab again
   - Under "Virtual memory", click "Change..."

3. **Increase Paging File Size**
   - Uncheck "Automatically manage paging file size for all drives"
   - Select your C: drive (or main drive)
   - Select "Custom size"
   - Set:
     - **Initial size**: 2048 MB (2 GB)
     - **Maximum size**: 4096 MB (4 GB)
   - Click "Set"
   - Click "OK" on all dialogs
   - **Restart your computer**

## Solution 2: Use the Start Script (Temporary)

Double-click `start-server.bat` in the gym-backend folder. This uses minimal memory settings.

## Solution 3: Manual Run with Minimal Memory

Run in PowerShell from gym-backend folder:
```powershell
$env:MAVEN_OPTS="-Xmx128m -Xms64m -XX:MaxMetaspaceSize=64m -XX:+UseSerialGC"
mvn spring-boot:run
```

## Solution 4: Close Other Applications

Before starting the server:
- Close browser tabs
- Close other applications (VS Code, IDEs, etc.)
- This frees up RAM for the JVM

## Verify Success

After applying any solution, you should see:
```
Tomcat started on port 9999 (http) with context path '/'
Started GymManagementSystemApplication in X.XXX seconds
```

Then access: http://localhost:9999

## Still Having Issues?

If problems persist after increasing virtual memory:
1. Restart your computer
2. Check available RAM: Task Manager → Performance → Memory
3. Ensure you have at least 2GB free RAM
4. Consider upgrading your system RAM if consistently low
