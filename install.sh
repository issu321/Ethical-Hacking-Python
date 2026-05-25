#!/bin/bash
# Ethical Hacking Python - Linux Installer
# Developed by issu321
# https://github.com/issu321/Ethical-Hacking-Python

set -e

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${CYAN}"
cat assets/banner.txt
echo -e "${NC}"

# Upgrade pip
echo -e "${CYAN}[INFO] Upgrading pip...${NC}"
pip install --upgrade pip

# Install requirements
echo -e "${CYAN}[INFO] Installing dependencies...${NC}"
pip install -r requirements.txt

# Handle scapy permission note
if ! python -c "import scapy" 2>/dev/null; then
    echo -e "${YELLOW}[WARN] scapy installation may require additional system packages.${NC}"
    echo -e "${YELLOW}[WARN] On Kali/Debian: sudo apt-get install libpcap-dev${NC}"
fi

echo -e "${GREEN}[OK] Installation complete!${NC}"
echo -e "${CYAN}[INFO] Launching Ethical Hacking Python...${NC}"

# Launch Streamlit
python -m streamlit run app.py
