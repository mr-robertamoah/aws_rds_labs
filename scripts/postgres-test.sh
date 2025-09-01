#!/bin/bash

# PostgreSQL Connection Test Script
# This script tests connection to PostgreSQL RDS instance

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}Starting PostgreSQL RDS Connection Test...${NC}"

# Check if environment variables are set
if [ -z "$DB_HOST" ] || [ -z "$DB_USER" ] || [ -z "$DB_PASSWORD" ]; then
    echo -e "${RED}Error: Required environment variables not set${NC}"
    echo "Required: DB_HOST, DB_USER, DB_PASSWORD"
    exit 1
fi

# Default values
DB_PORT=${DB_PORT:-5432}
DB_NAME=${DB_NAME:-postgres}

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
        echo -e "${YELLOW}⚠ Cannot test connectivity, proceeding with PostgreSQL connection test${NC}"
    fi
fi

# Test PostgreSQL connection
echo -e "${YELLOW}Testing PostgreSQL connection...${NC}"
export PGPASSWORD=$DB_PASSWORD

psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" \
     -c "SELECT 'Connection successful' as status, version(), now() as current_time;" \
     2>/logs/postgres_error.log

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ PostgreSQL connection successful${NC}"
    
    # Run additional tests
    echo -e "${YELLOW}Running additional PostgreSQL tests...${NC}"
    
    # Test database operations
    psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" \
         -c "\l" \
         -c "SHOW server_version;" \
         -c "SELECT current_database(), current_user;" \
         2>/logs/postgres_test.log
    
    echo -e "${GREEN}✓ PostgreSQL tests completed successfully${NC}"
    echo "$(date): PostgreSQL connection test passed" >> /logs/postgres_connection.log
else
    echo -e "${RED}✗ PostgreSQL connection failed${NC}"
    echo "Check /logs/postgres_error.log for details"
    echo "$(date): PostgreSQL connection test failed" >> /logs/postgres_connection.log
    exit 1
fi
