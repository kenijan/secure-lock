#!/usr/bin/env bash

# ── Colors ──
RED="\033[1;31m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
BLUE="\033[1;34m"
CYAN="\033[1;36m"
RESET="\033[0m"

INSTALL_DIR="$HOME/.secure-lock"
BASHRC="$HOME/.bashrc"
LOCK_CMD="python $INSTALL_DIR/main.py"

clear
echo -e "${CYAN}"
echo "╔══════════════════════════════════════╗"
echo "║        Secure Lock Setup Wizard      ║"
echo "╚══════════════════════════════════════╝"
echo -e "${RESET}"

# ── Input ──
read -p $'\033[1;33mEnter Name -> \033[0m' NAME
read -p $'\033[1;33mEnter Username -> \033[0m' USERNAME
read -s -p $'\033[1;33mEnter Password -> \033[0m' PASSWORD
echo
read -s -p $'\033[1;33mConfirm Password -> \033[0m' PASSWORD2
echo

if [ "$PASSWORD" != "$PASSWORD2" ]; then
    echo -e "${RED}[!] Passwords do not match!${RESET}"
    exit 1
fi

echo -e "${GREEN}-> Detecting OS...${RESET}"

# ── Install fastfetch ──
if command -v pkg >/dev/null 2>&1; then
    echo -e "${GREEN}-> Termux detected${RESET}"
    pkg update -y
    pkg install fastfetch -y

elif command -v apt >/dev/null 2>&1; then
    echo -e "${GREEN}-> Debian/Kali/Ubuntu detected${RESET}"
    sudo apt update
    sudo apt install fastfetch -y

elif command -v apk >/dev/null 2>&1; then
    echo -e "${GREEN}-> Alpine detected${RESET}"
    apk update
    apk add fastfetch

elif command -v pacman >/dev/null 2>&1; then
    echo -e "${GREEN}-> Arch detected${RESET}"
    sudo pacman -Sy --noconfirm fastfetch
fi

echo -e "${GREEN}-> Installing Python dependencies...${RESET}"
pip install --upgrade pip
pip install pycolorx python-dotenv

echo -e "${GREEN}-> Creating install directory...${RESET}"
mkdir -p "$INSTALL_DIR"

# ── Check main.py exists ──
if [ ! -f "main.py" ]; then
    echo -e "${RED}[!] main.py not found in current directory${RESET}"
    echo -e "${YELLOW}Place main.py in this folder and run again${RESET}"
    exit 1
fi

echo -e "${GREEN}-> Creating .env file...${RESET}"
cat <<EOF > "$INSTALL_DIR/.env"
NAME=$NAME
USERNAME=$USERNAME
PASSWORD=$PASSWORD
EOF

echo -e "${GREEN}-> Moving main.py...${RESET}"
mv main.py "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/main.py"

echo -e "${GREEN}-> Configuring auto start...${RESET}"

if ! grep -q "$LOCK_CMD" "$BASHRC" 2>/dev/null; then
    {
        echo ""
        echo "# Secure Lock Auto Start"
        echo "$LOCK_CMD"
    } >> "$BASHRC"
    echo -e "${GREEN}[✓] Auto-start added to .bashrc${RESET}"
else
    echo -e "${YELLOW}[!] Already configured${RESET}"
fi

echo
echo -e "${CYAN}═══════════════════════════════════════${RESET}"
echo -e "${GREEN}[✓] Setup Completed Successfully${RESET}"
echo -e "${BLUE}-> Lock location:${RESET} $INSTALL_DIR"
echo -e "${BLUE}-> Auto start enabled${RESET}"
echo -e "${CYAN}═══════════════════════════════════════${RESET}"