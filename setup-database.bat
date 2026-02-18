@echo off
REM HeyTrisha API Database Setup Script for Windows
REM This script helps you set up the database for the API backend

echo ==========================================
echo HeyTrisha API Database Setup
echo ==========================================
echo.

REM Get database credentials
set /p ROOT_PASSWORD="Enter MySQL root password: "
set /p DB_NAME="Enter database name (default: heytrisha_api): "
if "%DB_NAME%"=="" set DB_NAME=heytrisha_api

set /p DB_HOST="Enter database host (default: localhost): "
if "%DB_HOST%"=="" set DB_HOST=localhost

set /p DB_PORT="Enter database port (default: 3306): "
if "%DB_PORT%"=="" set DB_PORT=3306

REM Create database
echo.
echo Creating database: %DB_NAME%...
mysql -u root -p%ROOT_PASSWORD% -h %DB_HOST% -P %DB_PORT% -e "CREATE DATABASE IF NOT EXISTS `%DB_NAME%` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>nul

if %ERRORLEVEL% EQU 0 (
    echo [OK] Database created successfully
) else (
    echo [ERROR] Failed to create database. Please check your credentials.
    pause
    exit /b 1
)

REM Run SQL script
echo.
echo Creating tables...
mysql -u root -p%ROOT_PASSWORD% -h %DB_HOST% -P %DB_PORT% %DB_NAME% < database\setup.sql 2>nul

if %ERRORLEVEL% EQU 0 (
    echo [OK] Tables created successfully
) else (
    echo [ERROR] Failed to create tables. Please check the SQL script.
    pause
    exit /b 1
)

echo.
echo [OK] Database setup complete!
echo.
echo Next steps:
echo 1. Update your .env file with these database credentials:
echo    DB_DATABASE=%DB_NAME%
echo    DB_HOST=%DB_HOST%
echo    DB_PORT=%DB_PORT%
echo.
echo 2. Run: php artisan key:generate
echo 3. Run: php artisan migrate:status (to verify)
echo.
pause


