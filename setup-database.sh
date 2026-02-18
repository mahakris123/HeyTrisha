#!/bin/bash

# HeyTrisha API Database Setup Script
# This script helps you set up the database for the API backend

echo "=========================================="
echo "HeyTrisha API Database Setup"
echo "=========================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if MySQL is available
if ! command -v mysql &> /dev/null; then
    echo -e "${RED}Error: MySQL client not found. Please install MySQL/MariaDB first.${NC}"
    exit 1
fi

# Get database credentials
echo -e "${YELLOW}Enter MySQL root password:${NC}"
read -s ROOT_PASSWORD

echo ""
echo -e "${YELLOW}Enter database name (default: heytrisha_api):${NC}"
read DB_NAME
DB_NAME=${DB_NAME:-heytrisha_api}

echo -e "${YELLOW}Enter database host (default: localhost):${NC}"
read DB_HOST
DB_HOST=${DB_HOST:-localhost}

echo -e "${YELLOW}Enter database port (default: 3306):${NC}"
read DB_PORT
DB_PORT=${DB_PORT:-3306}

# Create database
echo ""
echo -e "${GREEN}Creating database: ${DB_NAME}...${NC}"
mysql -u root -p"$ROOT_PASSWORD" -h "$DB_HOST" -P "$DB_PORT" -e "CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>/dev/null

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Database created successfully${NC}"
else
    echo -e "${RED}✗ Failed to create database. Please check your credentials.${NC}"
    exit 1
fi

# Run SQL script
echo ""
echo -e "${GREEN}Creating tables...${NC}"
mysql -u root -p"$ROOT_PASSWORD" -h "$DB_HOST" -P "$DB_PORT" "$DB_NAME" < database/setup.sql 2>/dev/null

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Tables created successfully${NC}"
else
    echo -e "${RED}✗ Failed to create tables. Please check the SQL script.${NC}"
    exit 1
fi

# Verify tables
echo ""
echo -e "${GREEN}Verifying tables...${NC}"
TABLE_COUNT=$(mysql -u root -p"$ROOT_PASSWORD" -h "$DB_HOST" -P "$DB_PORT" "$DB_NAME" -e "SHOW TABLES;" 2>/dev/null | wc -l)

if [ "$TABLE_COUNT" -gt 0 ]; then
    echo -e "${GREEN}✓ Database setup complete!${NC}"
    echo ""
    echo -e "${YELLOW}Next steps:${NC}"
    echo "1. Update your .env file with these database credentials:"
    echo "   DB_DATABASE=${DB_NAME}"
    echo "   DB_HOST=${DB_HOST}"
    echo "   DB_PORT=${DB_PORT}"
    echo ""
    echo "2. Run: php artisan key:generate"
    echo "3. Run: php artisan migrate:status (to verify)"
else
    echo -e "${RED}✗ Tables not found. Please check the setup.${NC}"
    exit 1
fi


