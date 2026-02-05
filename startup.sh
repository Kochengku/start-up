#!/bin/sh

GREEN="\033[1;32m"
CYAN="\033[1;36m"
YELLOW="\033[1;33m"
RESET="\033[0m"

clear
echo -e "${CYAN}"
cat << "EOF"
██╗  ██╗ ██████╗  ██████╗██╗  ██╗███████╗███╗   ██╗ ██████╗ ███████╗
██║ ██╔╝██╔═══██╗██╔════╝██║  ██║██╔════╝████╗  ██║██╔════╝ ██╔════╝
█████╔╝ ██║   ██║██║     ███████║█████╗  ██╔██╗ ██║██║  ███╗███████╗
██╔═██╗ ██║   ██║██║     ██╔══██║██╔══╝  ██║╚██╗██║██║   ██║╚════██║
██║  ██╗╚██████╔╝╚██████╗██║  ██║███████╗██║ ╚████║╚██████╔╝███████║
╚═╝  ╚═╝ ╚═════╝  ╚═════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═══╝ ╚═════╝ ╚══════╝
EOF

echo -e "${YELLOW}🚀 KOCHENG'S NODE PLATFORM 🚀${RESET}"
echo ""
echo -e "${GREEN}🖥 CPU        :${RESET} $(nproc) Core"
echo -e "${GREEN}🧠 RAM        :${RESET} $(free -m | awk '/Mem:/ {print $2}') MB"
echo -e "${GREEN}⚙️ NodeJS     :${RESET} $(node -v)"
echo -e "${GREEN}🔒 Heap Limit :${RESET} 1024 MB"
echo ""

# Update repo jika ada
if [ -d .git ]; then
  echo -e "${CYAN}🔄 Updating repository...${RESET}"
  git pull || true
fi

# Install deps
if [ -f package.json ]; then
  echo -e "${CYAN}📦 Installing dependencies...${RESET}"
  npm install --omit=dev
fi

echo ""
echo -e "${CYAN}▶ Starting application...${RESET}"
echo ""

# Auto detect app
if [ -f package.json ] && grep -q "\"start\"" package.json; then
  exec node --max-old-space-size=1024 $(npm bin)/npm start
elif [ -f index.js ]; then
  exec node --max-old-space-size=1024 index.js
elif [ -f app.js ]; then
  exec node --max-old-space-size=1024 app.js
else
  echo -e "${YELLOW}⚠ No app detected. Idle mode.${RESET}"
  exec node --max-old-space-size=1024 -e "setInterval(()=>{},1000)"
fi
