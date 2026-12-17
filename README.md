import pypandoc, os

readme = r'''<p align="center">
  <img src="assets/skull.jpg" width="220" alt="ZERTAL TERMINAL">
</p>

<h1 align="center">⚡ ZERTAL TERMINAL</h1>

<p align="center">
  <strong>Custom Terminal Environment for Termux</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-2.0.1-ff3030?style=flat-square">
  <img src="https://img.shields.io/badge/release-2026-777777?style=flat-square">
  <img src="https://img.shields.io/badge/platform-Termux-00a884?style=flat-square&logo=termux">
  <img src="https://img.shields.io/badge/shell-Fish-ffffff?style=flat-square&logo=fish&logoColor=black">
  <img src="https://img.shields.io/badge/script-Bash-4EAA25?style=flat-square&logo=gnubash&logoColor=white">
  <img src="https://img.shields.io/badge/host-GitHub-181717?style=flat-square&logo=github">
  <img src="https://img.shields.io/badge/license-Not%20specified-lightgrey?style=flat-square">
</p>

<p align="center">
  <b>Developed by AHURA</b> · <i>You see the name, not the story.</i>
</p>

---

## ◈ ABOUT THE PROJECT

**ZERTAL TERMINAL** is a customized command-line environment built for **Termux on Android**.

It enhances the standard terminal experience with a personalized Fish shell, a custom startup interface, Matrix animation, terminal artwork, and device information.

ZERTAL is designed to give your terminal a distinct identity while keeping installation and everyday use straightforward.

> A terminal is more than a place to execute commands. It is your own working environment.

## ◈ FEATURES

| Feature | Description |
|---|---|
| Custom interface | Personalized ZERTAL startup screen and prompt. |
| Matrix animation | Startup animation powered by `cmatrix`. |
| Terminal artwork | Skull image rendered with `chafa`. |
| System information | Displays available device and system details. |
| Personal username | Saves the username locally after first launch. |
| Fish shell | Uses Fish as the interactive shell. |
| Auto startup | Launches ZERTAL when an interactive Termux session opens. |

---

# ◈ INSTALLATION

Follow these steps in order. Run each command in Termux.

### STEP 01 — Install Requirements

```bash
pkg update -y && pkg upgrade -y && pkg install -y git bash
```

### STEP 02 — Clone the Repository

```bash
git clone https://github.com/Ahora-ir/Zertal-Terminal2.git
```

### STEP 03 — Enter the Project Directory

```bash
cd Zertal-Terminal2
```

### STEP 04 — Remove Previous ZERTAL V1 Startup

If you have the previous ZERTAL TERMINAL version installed, remove its automatic startup entry:

```bash
sed -i '/^# ZERTAL_AUTO_START$/,/^[[:space:]]*fi[[:space:]]*$/d' ~/.bashrc
```

This disables the old V1 startup entry. It does not delete the previous project files.

If you have never installed V1, skip this step.

### STEP 05 — Save ZERTAL V2 Startup

Register ZERTAL V2 to start automatically in interactive Termux sessions:

```bash
grep -q 'ZERTAL_TERMINAL2_AUTO_START' ~/.bashrc 2>/dev/null || printf '\n# ZERTAL_TERMINAL2_AUTO_START\nif [ -t 0 ] && [ -z "$ZERTAL_TERMINAL2_STARTED" ]; then\n  export ZERTAL_TERMINAL2_STARTED=1\n  exec "$PREFIX/bin/fish" --init-command "source '\''$HOME/.config/fish/Zertalv2.fish'\''"\nfi\n' >> ~/.bashrc
```

### STEP 06 — Run the Installer

```bash
bash Zertal.sh
```

After installation, close and reopen Termux. ZERTAL TERMINAL will start automatically.

---

## ◈ PROJECT STRUCTURE

```text
Zertal-Terminal2/
├── assets/
│   └── skull.jpg
├── Zertal.sh
├── Zertalv2.fish
└── README.md
```

| File | Purpose |
|---|---|
| `Zertal.sh` | Installs required packages and copies project files. |
| `Zertalv2.fish` | Main Fish shell configuration. |
| `assets/skull.jpg` | Startup artwork. |
| `README.md` | Project documentation. |

## ◈ CONFIGURATION

Installed configuration files are stored under the Termux home directory.

**Main Fish configuration**

```text
~/.config/fish/Zertalv2.fish
```

**Startup artwork**

```text
~/.config/fish/assets/skull.jpg
```

**Saved username**

```text
~/.config/fish/zertal_name
```

To edit the main configuration:

```bash
nano ~/.config/fish/Zertalv2.fish
```

To change the saved username:

```bash
nano ~/.config/fish/zertal_name
```

---

## ◈ NOTES

> [!NOTE]
> ZERTAL V2 installation and automatic startup registration are separate steps. Complete all six installation steps in order.

> [!IMPORTANT]
> If you are upgrading from ZERTAL V1, complete STEP 04 before enabling V2 to avoid having both startup entries.

> [!WARNING]
> The installer requires an internet connection to update Termux and install dependencies.

> [!CAUTION]
> Keep the project filenames and paths unchanged. The installer expects `Zertalv2.fish` and `assets/skull.jpg` at the paths shown in the repository structure.

> [!TIP]
> You can edit the Fish configuration at any time. Changes take effect in a new Fish session.

---

## ◈ TROUBLESHOOTING

**Fish is missing**

```bash
pkg install fish -y
```

**Matrix animation is missing**

```bash
pkg install cmatrix -y
```

**The skull image is not displayed**

```bash
pkg install chafa -y
```

Check that the image was installed:

```bash
ls ~/.config/fish/assets/skull.jpg
```

**A shared-library error appears**

```bash
pkg update && pkg upgrade -y
```

**ZERTAL does not start automatically**

Check that the startup entry exists:

```bash
grep -n 'ZERTAL_TERMINAL2_AUTO_START' ~/.bashrc
```

Also check that the Fish configuration exists:

```bash
ls -l ~/.config/fish/Zertalv2.fish
```

---

## ◈ DISABLE AUTOMATIC STARTUP

To stop ZERTAL V2 from launching automatically without deleting its installed files:

```bash
sed -i '/^# ZERTAL_TERMINAL2_AUTO_START$/,/^fi$/d' ~/.bashrc
```

Restart Termux to return to the default startup environment.

---

## ◈ PROJECT LANGUAGE COMPOSITION

The project consists of two shell scripts. The chart below is an illustrative breakdown by project source files, not a measured GitHub Linguist report.

```mermaid
pie showData
    title Project source files
    "Bash — installer" : 50
    "Fish — terminal configuration" : 50
```

---

## ◈ PROJECT INFORMATION

| Field | Details |
|---|---|
| Project | ZERTAL TERMINAL |
| Version | 2.0.1 |
| Release year | 2026 |
| Platform | Termux / Android |
| Interactive shell | Fish |
| Installer | Bash |
| Developer | AHURA |
| Repository | [Ahora-ir/Zertal-Terminal2](https://github.com/Ahora-ir/Zertal-Terminal2) |
| Previous version | [Zertal-Terminal](https://github.com/Ahora-ir/Zertal-Terminal) |

## ◈ DEVELOPER

<p align="center">
  <strong>AHURA / ZERTAL</strong>
  <br>
  Developer · Script Creator
  <br><br>
  <em>You see the name, not the story.</em>
</p>

<p align="center">
  <a href="https://github.com/Ahora-ir/Zertal-Terminal2">
    <img src="https://img.shields.io/badge/Explore%20the%20Repository-GitHub-181717?style=for-the-badge&logo=github">
  </a>
</p>

---

<p align="center">
  <strong>⚡ ZERTAL TERMINAL V2.0.1</strong>
  <br>
  <sub>Built with identity. Designed for the terminal.</sub>
  <br><br>
  <strong>AHURA / ZERTAL</strong>
</p>
'''

output_path = "/mnt/data/README.md"
pypandoc.convert_text(readme, to="md", format="md", outputfile=output_path, extra_args=["--standalone"])
print(f"Created: {output_path}")

