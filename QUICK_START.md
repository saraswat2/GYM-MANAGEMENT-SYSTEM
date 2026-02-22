# Gym Management System - Quick Start Guide

## Prerequisites
- Java 17 or higher
- Node.js 16 or higher
- PostgreSQL (optional - can use H2 instead)

## Option 1: Quick Start with H2 Database (No PostgreSQL needed)

### Backend Setup
```bash
cd gym-backend
start-with-h2.bat
```

The backend will start on: http://localhost:9999

### Frontend Setup
Open a new terminal:
```bash
cd gym-frontend
npm install
npm run dev
```

The frontend will start on: http://localhost:5173

## Option 2: Start with PostgreSQL

### Step 1: Setup PostgreSQL Database
```sql
-- Create database
CREATE DATABASE gymdb;
```

### Step 2: Configure Database Connection
Edit `gym-backend/src/main/resources/application.yaml`:
- Update username/password if different from defaults

### Step 3: Start Backend
```bash
cd gym-backend
start-server.bat
```

### Step 4: Start Frontend
```bash
cd gym-frontend
npm run dev
```

## Access the Application

- Frontend: http://localhost:5173
- Backend API: http://localhost:9999
- H2 Console (if using H2): http://localhost:9999/h2-console
  - JDBC URL: jdbc:h2:file:./data/gymdb
  - Username: sa
  - Password: (leave empty)

## Default Login Credentials

- Username: admin
- Password: admin123

## API Endpoints

- Dashboard: http://localhost:9999/api/home/dashboard
- Members: http://localhost:9999/api/members
- Trainers: http://localhost:9999/api/trainers
- Plans: http://localhost:9999/api/plans
- Payments: http://localhost:9999/api/payments
- Attendance: http://localhost:9999/api/attendance

## Troubleshooting

### Backend won't start
1. Check if Java 17+ is installed: `java -version`
2. Check if port 9999 is available
3. See DATABASE_SETUP.md for database issues

### Frontend won't start
1. Install dependencies: `npm install`
2. Check if port 5173 is available
3. Ensure backend is running first

### Memory Issues
- Use H2 database instead of PostgreSQL (lighter)
- Close other applications
- See DATABASE_SETUP.md for memory optimization

## Project Structure

```
Gym-Management-System/
├── gym-backend/          # Spring Boot backend
│   ├── src/
│   ├── start-server.bat  # Start with PostgreSQL
│   └── start-with-h2.bat # Start with H2
├── gym-frontend/         # React frontend
│   ├── src/
│   └── package.json
└── QUICK_START.md        # This file
```
