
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
ASSET_SOURCE="$PROJECT_DIR/assets"

CONFIG_DIR="$HOME/.config/fish"
ASSET_DEST="$CONFIG_DIR/assets"
FISH_DEST="$CONFIG_DIR/Zertalv2.fish"
NAME_FILE="$CONFIG_DIR/zertal_name"
BASHRC="$HOME/.bashrc"

START_MARKER="# ZERTAL_TERMINAL2_AUTO_START"
END_MARKER="# END_ZERTAL_TERMINAL2_AUTO_START"

RED='\033[1;31m'
WHITE='\033[1;37m'
GREEN='\033[1;32m'
RESET='\033[0m'

clear

printf "${WHITE}"
printf "============================================================\n"
printf "                    ZERTAL TERMINAL\n"
printf "                       %s\n" "$VERSION"
printf "============================================================\n"
printf "${RESET}\n"

# ------------------------------------------------------------
# Check project files
# ------------------------------------------------------------

if [ ! -f "$FISH_SOURCE" ]; then
    printf "${RED}[ERROR] Zertalv2.fish not found!${RESET}\n"
    exit 1
fi

if [ ! -f "$ASSET_SOURCE/skull.jpg" ]; then
    printf "${RED}[ERROR] assets/skull.jpg not found!${RESET}\n"
    exit 1
fi

# ------------------------------------------------------------
# Update Termux packages
# ------------------------------------------------------------

printf "${WHITE}[1/5] Updating package lists...${RESET}\n"

pkg update -y

# ------------------------------------------------------------
# Install required packages
# ------------------------------------------------------------

printf "${WHITE}[2/5] Installing required packages...${RESET}\n"

if ! pkg install -y fish cmatrix chafa coreutils; then
    printf "${RED}[ERROR] Package installation failed.${RESET}\n"
    exit 1
fi

# ------------------------------------------------------------
# Prepare configuration directories
# ------------------------------------------------------------

printf "${WHITE}[3/5] Preparing configuration...${RESET}\n"

mkdir -p "$CONFIG_DIR"
mkdir -p "$ASSET_DEST"

cp "$FISH_SOURCE" "$FISH_DEST"
cp "$ASSET_SOURCE/skull.jpg" "$ASSET_DEST/skull.jpg"

# ------------------------------------------------------------
# Disable previous ZERTAL V1 auto-start block
# Keep unrelated bashrc content untouched.
# ------------------------------------------------------------

printf "${WHITE}[4/5] Checking previous terminal configuration...${RESET}\n"

if [ -f "$BASHRC" ]; then
    python - "$BASHRC" <<'PY'
import re
import sys
from pathlib import Path

path = Path(sys.argv[1])
content = path.read_text()

# Remove the previous V1 auto-start block only.
pattern = (
    r'(?ms)^# ZERTAL_AUTO_START[ \t]*\n'
    r'.*?^[ \t]*fi[ \t]*(?:\n|$)'
)

content = re.sub(pattern, '', content)

# Remove an earlier V2 block if the installer is run again.
pattern_v2 = (
    r'(?ms)^# ZERTAL_TERMINAL2_AUTO_START[ \t]*\n'
    r'.*?^# END_ZERTAL_TERMINAL2_AUTO_START[ \t]*(?:\n|$)'
)

content = re.sub(pattern_v2, '', content)

path.write_text(content.rstrip() + "\n")
PY
fi

# ------------------------------------------------------------
# Register V2 auto-start
# ------------------------------------------------------------

cat >> "$BASHRC" <<'EOF'

# ZERTAL_TERMINAL2_AUTO_START
if [ -t 0 ] && [ -z "$ZERTAL_TERMINAL2_STARTED" ]; then
    export ZERTAL_TERMINAL2_STARTED=1
    exec "$PREFIX/bin/fish" --init-command "source '$HOME/.config/fish/Zertalv2.fish'"
fi
# END_ZERTAL_TERMINAL2_AUTO_START
EOF

# ------------------------------------------------------------
# Finish
# ------------------------------------------------------------

printf "${WHITE}[5/5] Installation completed.${RESET}\n\n"

printf "${GREEN}[SUCCESS] ZERTAL TERMINAL %s installed.${RESET}\n" "$VERSION"
printf "${WHITE}Restart Termux to start your new terminal.${RESET}\n"

printf "\n"
