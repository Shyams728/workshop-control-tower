#!/bin/bash

# Workshop Control Tower - Deployment Script
# This script automates the deployment process

set -e

echo "======================================"
echo "Workshop Control Tower Deployment"
echo "Version 2.0 - February 2026"
echo "======================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check Python version
echo "Checking Python version..."
PYTHON_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
REQUIRED_VERSION="3.9"

if [ "$(printf '%s\n' "$REQUIRED_VERSION" "$PYTHON_VERSION" | sort -V | head -n1)" != "$REQUIRED_VERSION" ]; then 
    echo -e "${RED}Error: Python 3.9 or higher is required${NC}"
    echo "Current version: $PYTHON_VERSION"
    exit 1
fi
echo -e "${GREEN}✓ Python $PYTHON_VERSION detected${NC}"

# Check if MySQL is installed
echo "Checking MySQL installation..."
if ! command -v mysql &> /dev/null; then
    echo -e "${YELLOW}Warning: MySQL client not found${NC}"
    echo "Please install MySQL: sudo apt install mysql-client"
else
    echo -e "${GREEN}✓ MySQL client found${NC}"
fi

# Create virtual environment
echo ""
echo "Setting up Python virtual environment..."
if [ ! -d "venv" ]; then
    python3 -m venv venv
    echo -e "${GREEN}✓ Virtual environment created${NC}"
else
    echo -e "${YELLOW}Virtual environment already exists${NC}"
fi

# Activate virtual environment
source venv/bin/activate

# Upgrade pip
echo "Upgrading pip..."
pip install --upgrade pip > /dev/null 2>&1
echo -e "${GREEN}✓ pip upgraded${NC}"

# Install dependencies
echo ""
echo "Installing Python dependencies..."
pip install -r requirements.txt
echo -e "${GREEN}✓ Dependencies installed${NC}"

# Setup environment file
echo ""
if [ ! -f ".env" ]; then
    echo "Setting up environment configuration..."
    cp .env.example .env
    echo -e "${YELLOW}⚠ Please edit .env file with your database credentials${NC}"
    echo "  Database settings are in .env file"
else
    echo -e "${GREEN}✓ .env file already exists${NC}"
fi

# Create necessary directories
echo ""
echo "Creating application directories..."
mkdir -p logs
mkdir -p data
mkdir -p assets
echo -e "${GREEN}✓ Directories created${NC}"

# Database setup prompt
echo ""
echo -e "${YELLOW}======================================"
echo "Database Setup Required"
echo "======================================${NC}"
echo ""
echo "Please ensure:"
echo "  1. MySQL is running"
echo "  2. Database 'workshop' is created"
echo "  3. Schema is imported from database_schema.sql"
echo "  4. Sample data is imported (optional) from sample_data.sql"
echo ""
echo "Commands:"
echo "  mysql -u root -p -e 'CREATE DATABASE workshop;'"
echo "  mysql -u root -p workshop < database_schema.sql"
echo "  mysql -u root -p workshop < sample_data.sql"
echo ""

# Test database connection
read -p "Test database connection now? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Testing database connection..."
    python3 << END
import os
from utils.database import DatabaseManager

try:
    db = DatabaseManager()
    if db.test_connection():
        print("\033[92m✓ Database connection successful\033[0m")
    else:
        print("\033[91m✗ Database connection failed\033[0m")
        print("Please check your .env file settings")
except Exception as e:
    print(f"\033[91m✗ Error: {e}\033[0m")
END
fi

# Deployment complete
echo ""
echo -e "${GREEN}======================================"
echo "Deployment Complete!"
echo "======================================${NC}"
echo ""
echo "Next steps:"
echo "  1. Edit .env file with your database credentials"
echo "  2. Import database schema and sample data"
echo "  3. Run the application:"
echo ""
echo -e "${GREEN}     streamlit run app.py${NC}"
echo ""
echo "  4. Open browser at: http://localhost:8501"
echo ""
echo "Demo Login:"
echo "  Username: DEMO"
echo "  Password: (any)"
echo ""
echo -e "${YELLOW}For production deployment, see README.md${NC}"
echo ""

# Deactivate virtual environment
deactivate
