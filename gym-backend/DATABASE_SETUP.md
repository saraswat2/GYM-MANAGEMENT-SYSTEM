# Database Setup Guide

## Option 1: Install PostgreSQL (Recommended)

### Step 1: Download PostgreSQL
1. Go to: https://www.postgresql.org/download/windows/
2. Download the installer for Windows
3. Run the installer

### Step 2: Installation Settings
- Port: 5432 (default)
- Username: postgres
- Password: postgres (or your choice)
- Remember your password!

### Step 3: Create Database
After installation, open Command Prompt or PowerShell and run:

```bash
# Login to PostgreSQL
psql -U postgres

# Create database (inside psql)
CREATE DATABASE gymdb;

# Exit psql
\q
```

Or use pgAdmin (comes with PostgreSQL):
1. Open pgAdmin
2. Right-click on "Databases"
3. Create > Database
4. Name: gymdb
5. Click Save

### Step 4: Update Configuration (if you used different password)
Edit `gym-backend/src/main/resources/application.yaml`:
```yaml
spring:
  datasource:
    password: YOUR_PASSWORD_HERE
```

### Step 5: Start the Backend
Run: `gym-backend/start-server.bat`

---

## Option 2: Use H2 Database (In-Memory, No Installation)

If you don't want to install PostgreSQL, you can use H2 (in-memory database).

### Step 1: Update application.yaml
The project includes an H2 configuration file. Copy this content to `application.yaml`:

```yaml
server:
  port: 9999

spring:
  datasource:
    url: jdbc:h2:file:./gymdb
    username: sa
    password: 
    driver-class-name: org.h2.Driver

  h2:
    console:
      enabled: true
      path: /h2-console

  jpa:
    hibernate:
      ddl-auto: update
    show-sql: true
```

### Step 2: Update pom.xml
Uncomment the H2 dependency in `pom.xml` (around line 60).

### Step 3: Start the Backend
Run: `gym-backend/start-server.bat`

---

## Verify Backend is Running

1. Backend should start on: http://localhost:9999
2. Check console for: "Started GymManagementSystemApplication"
3. Test API: http://localhost:9999/api/home/dashboard

## Troubleshooting

### "Connection refused" error
- PostgreSQL is not running
- Start PostgreSQL service from Windows Services

### "Database gymdb does not exist"
- Create the database using steps above

### "Password authentication failed"
- Update password in application.yaml to match your PostgreSQL password
