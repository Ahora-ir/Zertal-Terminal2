
#!/data/data/com.termux/files/usr/bin/bash

# ============================================================
# ZERTAL TERMINAL
# Version  : V2.0.1
# Developer: AHURA
# ============================================================

set -e

VERSION="V2.0.1"
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

FISH_SOURCE="$PROJECT_DIR/Zertalv2.fish"
SKULL_SOURCE="$PROJECT_DIR/assets/skull.jpg"

CONFIG_DIR="$HOME/.config/fish"
ASSET_DIR="$CONFIG_DIR/assets"

FISH_DEST="$CONFIG_DIR/Zertalv2.fish"
SKULL_DEST="$ASSET_DIR/skull.jpg"

WHITE='\033[1;37m'
RED='\033[1;31m'
GREEN='\033[1;32m'
RESET='\033[0m'

# ------------------------------------------------------------
# Header
# ------------------------------------------------------------

clear

printf "${WHITE}"
printf "============================================================\n"
printf "                    ZERTAL TERMINAL\n"
printf "                       %s\n" "$VERSION"
printf "============================================================\n"
printf "${RESET}\n"

# ------------------------------------------------------------
# Validate project files
# ------------------------------------------------------------

printf "${WHITE}[1/4] Checking project files...${RESET}\n"

if [ ! -f "$FISH_SOURCE" ]; then
    printf "${RED}[ERROR] Zertalv2.fish was not found.${RESET}\n"
    exit 1
fi

if [ ! -f "$SKULL_SOURCE" ]; then
    printf "${RED}[ERROR] assets/skull.jpg was not found.${RESET}\n"
    exit 1
fi

# ------------------------------------------------------------
# Update Termux
# ------------------------------------------------------------

printf "${WHITE}[2/4] Updating Termux packages...${RESET}\n"

if ! pkg update -y; then
    printf "${RED}[ERROR] Package update failed.${RESET}\n"
    exit 1
fi

# ------------------------------------------------------------
# Install dependencies
# ------------------------------------------------------------

printf "${WHITE}[3/4] Installing required packages...${RESET}\n"

if ! pkg install -y fish cmatrix chafa coreutils; then
    printf "${RED}[ERROR] Required packages could not be installed.${RESET}\n"
    exit 1
fi

# ------------------------------------------------------------
# Install ZERTAL files
# ------------------------------------------------------------

printf "${WHITE}[4/4] Installing ZERTAL configuration...${RESET}\n"

mkdir -p "$ASSET_DIR"

cp "$FISH_SOURCE" "$FISH_DEST"
cp "$SKULL_SOURCE" "$SKULL_DEST"

# ------------------------------------------------------------
# Installation complete
# ------------------------------------------------------------

printf "\n"
printf "${GREEN}============================================================${RESET}\n"
printf "${GREEN}       ZERTAL TERMINAL %s INSTALLED${RESET}\n" "$VERSION"
printf "${GREEN}============================================================${RESET}\n"

printf "\n"
printf "${WHITE}Fish configuration:${RESET}\n"
printf "%s\n" "$FISH_DEST"

printf "\n"
printf "${WHITE}Skull image:${RESET}\n"
printf "%s\n" "$SKULL_DEST"

printf "\n"
printf "${WHITE}Installation completed successfully.${RESET}\n"
printf "${WHITE}Follow the README instructions to enable ZERTAL.${RESET}\n"
printf "\n"
