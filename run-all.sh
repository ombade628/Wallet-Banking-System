#!/bin/bash

# Color codes for pretty output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Starting JavaBank Full Stack App${NC}"
echo -e "${GREEN}========================================${NC}"

# --- 1. Check if .env exists ---
if [ ! -f .env ]; then
    echo -e "${RED}[ERROR] .env file not found in this folder!${NC}"
    echo "Please create it with your database credentials."
    exit 1
fi

# --- 2. Check if Node.js is installed ---
if ! command -v node &> /dev/null; then
    echo -e "${RED}[ERROR] Node.js is not installed!${NC}"
    echo "Please install Node.js from https://nodejs.org/"
    exit 1
fi

# --- 3. Check if Frontend dependencies are installed ---
if [ ! -d "javabank-frontend/node_modules" ]; then
    echo -e "${YELLOW}[INFO] node_modules not found in frontend. Running npm install...${NC}"
    echo "This may take a few minutes on the first run."
    cd javabank-frontend || exit
    npm install
    cd ..
    echo -e "${GREEN}[INFO] Frontend dependencies installed successfully.${NC}"
else
    echo -e "${GREEN}[INFO] Frontend dependencies already installed.${NC}"
fi

# --- 4. Load .env variables and Start Backend ---
echo -e "\n${YELLOW}[1/2] Starting Spring Boot Backend...${NC}"
(
    cd Wallet-Banking-System || exit
    # Load variables from the parent .env file
    export $(grep -v '^#' ../.env | xargs)
    ./mvnw spring-boot:run
) &
BACKEND_PID=$!

# --- 5. Wait for backend to initialize ---
echo -e "${YELLOW}Waiting 15 seconds for backend to initialize...${NC}"
sleep 15

# --- 6. Start Frontend ---
echo -e "${YELLOW}[2/2] Starting React Frontend...${NC}"
(
    cd javabank-frontend || exit
    npm run dev
) &
FRONTEND_PID=$!

# --- 7. Open Browser ---
echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}  Both services are launching!${NC}"
echo -e "${GREEN}  Backend: http://localhost:8080${NC}"
echo -e "${GREEN}  Frontend: http://localhost:3000${NC}"
echo -e "${GREEN}========================================${NC}"

echo -e "${YELLOW}Opening browser in 5 seconds...${NC}"
sleep 5

# Detect OS to open browser correctly
if [[ "$OSTYPE" == "darwin"* ]]; then
    open http://localhost:3000
else
    xdg-open http://localhost:3000
fi

echo -e "\n${GREEN}Done! Press Ctrl+C to stop both services.${NC}"

# Wait for both background processes to finish (so Ctrl+C kills both)
wait $BACKEND_PID $FRONTEND_PID