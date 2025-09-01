#!/bin/bash

# MySQL Connection Test Script
# This script tests connection to MySQL RDS instance

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Starting MySQL RDS Connection Test...${NC}"

# Check if environment variables are set
if [ -z "$DB_HOST" ] || [ -z "$DB_USER" ] || [ -z "$DB_PASSWORD" ]; then
    echo -e "${RED}Error: Required environment variables not set${NC}"
    echo "Required: DB_HOST, DB_USER, DB_PASSWORD"
    exit 1
fi

# Default values
DB_PORT=${DB_PORT:-3306}
DB_NAME=${DB_NAME:-mysql}

echo "Testing connection to: $DB_HOST:$DB_PORT"

# Test network connectivity first
echo -e "${YELLOW}Testing network connectivity...${NC}"
if timeout 10 bash -c "</dev/tcp/$DB_HOST/$DB_PORT" 2>/dev/null; then
    echo -e "${GREEN}✓ Network connectivity successful${NC}"
else
    echo -e "${YELLOW}Trying alternative connectivity test...${NC}"
    # Fallback to nc if available
    if command -v nc &> /dev/null; then
        if timeout 10 nc -z "$DB_HOST" "$DB_PORT" 2>/dev/null; then
            echo -e "${GREEN}✓ Network connectivity successful (via nc)${NC}"
        else
            echo -e "${RED}✗ Cannot reach $DB_HOST:$DB_PORT${NC}"
            exit 1
        fi
    else
        echo -e "${YELLOW}⚠ Cannot test connectivity, proceeding with MySQL connection test${NC}"
    fi
fi

# Test MySQL connection
echo -e "${YELLOW}Testing MySQL connection...${NC}"
MYSQL_PWD=$DB_PASSWORD mysql \
    -h "$DB_HOST" \
    -P "$DB_PORT" \
    -u "$DB_USER" \
    -e "SELECT 'Connection successful' as status, VERSION() as version, NOW() as current_time;" \
    2>/logs/mysql_error.log

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ MySQL connection successful${NC}"
    
    # Run additional tests
    echo -e "${YELLOW}Running additional MySQL tests...${NC}"
    
    # Test database operations
    MYSQL_PWD=$DB_PASSWORD mysql \
        -h "$DB_HOST" \
        -P "$DB_PORT" \
        -u "$DB_USER" \
        -e "SHOW DATABASES; SHOW VARIABLES LIKE 'version%';" \
        2>/logs/mysql_test.log
    
    echo -e "${GREEN}✓ MySQL tests completed successfully${NC}"
    echo "$(date): MySQL connection test passed" >> /logs/mysql_connection.log
else
    echo -e "${RED}✗ MySQL connection failed${NC}"
    echo "Check /logs/mysql_error.log for details"
    echo "$(date): MySQL connection test failed" >> /logs/mysql_connection.log
    exit 1
fi
