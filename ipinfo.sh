#!/data/data/com.termux/files/usr/bin/bash

# Color Codes
CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
MAGENTA='\033[1;35m'
RED='\033[1;31m'
RESET='\033[0m'

clear

# Slanted ASCII Banner ("INSHAL")
echo -e "${CYAN}"
cat << "EOF"
   ________  ________ __  _____    __ 
  /  _/ __ \/ ___/ / / / /   | / / 
  / // / / /\__ \/ /_/ / / /| | / /  
_/ // / / /___/ / __  / / ___ |/ /___
/___/_/ /_//____/_/ /_/ /_/  |_/_____/
EOF
echo -e "${RESET}"

echo -e "${MAGENTA}          Created by - Inshal${RESET}"
echo -e "${CYAN}=========================================${RESET}"
echo ""

echo -e "${YELLOW}[*] Fetching IP details...${RESET}"
echo ""

# Get Public IP
PUBLIC_IP=$(curl -s ifconfig.me)

# Get Local IP (Wi-Fi / Mobile Data)
LOCAL_IP=$(ip -4 addr show wlan0 2>/dev/null | grep -oP '(?<=inet\s)\d+(\.\d+){3}')
if [ -z "$LOCAL_IP" ]; then
    LOCAL_IP=$(ifconfig 2>/dev/null | grep -Eo 'inet (addr:)?([0-9]*\.){3}[0-9]*' | grep -v '127.0.0.1' | awk '{print $2}' | head -n 1)
fi

# Display Results
if [ -n "$PUBLIC_IP" ]; then
    echo -e "${GREEN}[+] Public IP Address : ${RESET}${PUBLIC_IP}"
else
    echo -e "${RED}[-] Public IP Address : Not Connected${RESET}"
fi

if [ -n "$LOCAL_IP" ]; then
    echo -e "${GREEN}[+] Local IP Address  : ${RESET}${LOCAL_IP}"
else
    echo -e "${RED}[-] Local IP Address  : Not Found${RESET}"
fi

echo ""
echo -e "${CYAN}=========================================${RESET}"
