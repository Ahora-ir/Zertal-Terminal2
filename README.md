<p align="center">
  <img src="assets/skull.jpg" width="220" alt="ZERTAL TERMINAL">
</p>

<h1 align="center">⚡ ZERTAL TERMINAL</h1>

<p align="center">
  <strong>V2.0.1</strong> · Custom Terminal Environment for Termux
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-2.0.1-white?style=flat-square" alt="Version 2.0.1">
  <img src="https://img.shields.io/badge/release-2026-blue?style=flat-square" alt="Release 2026">
  <img src="https://img.shields.io/badge/platform-Termux-green?style=flat-square" alt="Termux">
  <img src="https://img.shields.io/badge/shell-Fish-4B8BBE?style=flat-square" alt="Fish">
  <img src="https://img.shields.io/badge/installer-Bash-333333?style=flat-square" alt="Bash">
</p>

<p align="center">
  <a href="https://github.com/Ahora-ir/Zertal-Terminal2">GitHub Repository</a>
  ·
  <a href="https://github.com/Ahora-ir/Zertal-Terminal2/issues">Report an Issue</a>
</p>

---

## About

**ZERTAL TERMINAL** is a customized terminal environment for Android, built for Termux and powered by Fish shell.

It combines a Matrix-style startup animation, a custom terminal identity, device information, and an image-based ASCII-art display.

## Features

- Fish shell as the interactive shell.
- Matrix-style startup animation using CMatrix.
- Custom ZERTAL banner and terminal layout.
- Skull artwork rendered with Chafa.
- Device and system information display.
- Username prompt with local name saving.
- Bash installer for required packages and configuration files.
- Separate installation and startup activation.

## Installation

> [!IMPORTANT]
> Run the following steps in order inside Termux. The installer installs the required packages and copies the configuration files. Startup activation is handled separately.

### 01 · Install prerequisites

```bash
pkg update -y && pkg upgrade -y && pkg install -y git bash
```

### 02 · Clone the repository

```bash
git clone https://github.com/Ahora-ir/Zertal-Terminal2.git
```

### 03 · Enter the project directory

```bash
cd Zertal-Terminal2
```

### 04 · Remove the previous V1 auto-start entry

```bash
sed -i '/^# ZERTAL_AUTO_START$/,/^[[:space:]]*fi[[:space:]]*$/d' ~/.bashrc
```

> [!NOTE]
> Run this step only if you previously enabled ZERTAL TERMINAL V1. It removes the V1 startup block from `.bashrc`; it does not delete the old project files.

### 05 · Register ZERTAL TERMINAL V2 auto-start

```bash
grep -q 'ZERTAL_TERMINAL2_AUTO_START' ~/.bashrc 2>/dev/null || printf '\n# ZERTAL_TERMINAL2_AUTO_START\nif [ -t 0 ] && [ -z "$ZERTAL_TERMINAL2_STARTED" ]; then\n  export ZERTAL_TERMINAL2_STARTED=1\n  exec "$PREFIX/bin/fish" --init-command "source '\''$HOME/.config/fish/Zertalv2.fish'\''"\nfi\n' >> ~/.bashrc
```

### 06 · Run the installer

```bash
bash Zertal.sh
```

Close and reopen Termux to start ZERTAL TERMINAL.

## Project structure

```text
Zertal-Terminal2/
├── assets/
│   └── skull.jpg
├── Zertal.sh
├── Zertalv2.fish
└── README.md
```

## Installation paths

| Item | Destination |
|---|---|
| Fish configuration | `~/.config/fish/Zertalv2.fish` |
| Skull image | `~/.config/fish/assets/skull.jpg` |
| Saved username | `~/.config/fish/zertal_name` |

## Notes

> [!TIP]
> Keep `assets/skull.jpg` in the repository. The installer expects this exact file path and filename.

> [!WARNING]
> Do not rename `Zertal.sh`, `Zertalv2.fish`, or `assets/skull.jpg` unless you also update the installer and configuration references.

> [!CAUTION]
> The auto-start entry launches Fish from interactive Termux sessions. If you want to disable ZERTAL auto-start, remove the V2 block from `~/.bashrc`.

## Disable auto-start

To remove the ZERTAL TERMINAL V2 auto-start block:

```bash
sed -i '/^# ZERTAL_TERMINAL2_AUTO_START$/,/^[[:space:]]*fi[[:space:]]*$/d' ~/.bashrc
```

This disables automatic startup. It does not uninstall Fish or delete the ZERTAL configuration files.

## Project language composition

The repository contains one Bash installer and one Fish configuration source file.

```mermaid
pie showData
    title Source files by language
    "Bash" : 50
    "Fish" : 50
```

> [!NOTE]
> The chart represents the count of the two main source files (one Bash file and one Fish file). It is not a measurement of source-code lines or GitHub Linguist statistics.

## Project information

| Field | Details |
|---|---|
| Project | ZERTAL TERMINAL |
| Version | V2.0.1 |
| Release year | 2026 |
| Platform | Termux / Android |
| Main shell | Fish |
| Installer | Bash |
| Developer | AHURA |

---

<p align="center">
  <strong>AHURA · ZERTAL</strong><br>
  <sub>You see the name, not the story.</sub>
</p>
