# ⚡ ZERTAL TERMINAL

### A Custom Terminal Environment for Termux

```{=html}
<p align="center">
```
`<img src="assets/skull.jpg" width="220" alt="ZERTAL Terminal Skull">`{=html}
```{=html}
</p>
```
```{=html}
<p align="center">
```
`<strong>`{=html}Version 2.0.1`</strong>`{=html}`<br>`{=html}
`<strong>`{=html}Developed by AHURA`</strong>`{=html}`<br>`{=html}
`<em>`{=html}You see the name, not the story.`</em>`{=html}
```{=html}
</p>
```
```{=html}
<p align="center">
```
`<img src="https://img.shields.io/badge/PROJECT-ZERTAL-ff3030?style=for-the-badge">`{=html}
`<img src="https://img.shields.io/badge/VERSION-2.0.1-white?style=for-the-badge">`{=html}
`<img src="https://img.shields.io/badge/PLATFORM-TERMUX-00a884?style=for-the-badge">`{=html}
`<img src="https://img.shields.io/badge/SHELL-FISH-ffffff?style=for-the-badge">`{=html}
```{=html}
</p>
```

------------------------------------------------------------------------

## ◈ OVERVIEW

**ZERTAL TERMINAL** is a customized terminal environment designed for
**Termux on Android**.

It enhances the standard command-line experience with a distinctive
startup interface, Fish shell integration, terminal animation, system
information, and a personalized prompt.

> A terminal is more than a place to execute commands. It is your own
> working environment.

## ◈ PROJECT PHILOSOPHY

  Principle       Description
  --------------- --------------------------------------------------------
  Identity        A recognizable terminal interface.
  Simplicity      Straightforward installation and configuration.
  Performance     A lightweight environment for everyday terminal usage.
  Customization   A personalized shell experience.

ZERTAL enhances the Termux command-line environment; it does not replace
Termux itself.

## ◈ FEATURES

-   **Custom prompt:** Displays the current directory and system time.
-   **Matrix startup animation:** Powered by `cmatrix`.
-   **Terminal artwork:** Displays the ZERTAL identity alongside a skull
    image rendered by `chafa`.
-   **System information:** Shows available device, Android,
    architecture, kernel, and shell details.
-   **Personalized username:** Requests a username on first launch and
    stores it locally.
-   **Fish integration:** Uses Fish as the interactive shell.
-   **Automatic startup:** Can launch ZERTAL automatically in
    interactive Termux sessions.

## ◈ PREVIEW

```{=html}
<p align="center">
```
`<img src="assets/skull.jpg" width="300" alt="ZERTAL terminal artwork">`{=html}
```{=html}
</p>
```
## ◈ REQUIREMENTS

-   Android device with Termux installed.
-   Internet connection for downloading packages.
-   Git to clone the repository.

The installer installs these Termux packages:

-   `fish`
-   `cmatrix`
-   `chafa`
-   `coreutils`

------------------------------------------------------------------------

# ◈ INSTALLATION GUIDE

Follow the steps in order.

## STEP 01 --- Clone the Repository

``` bash
git clone https://github.com/Ahora-ir/Zertal-Terminal2.git
```

## STEP 02 --- Enter the Project Directory

``` bash
cd Zertal-Terminal2
```

## STEP 03 --- Make the Installer Executable

``` bash
chmod +x Zertal.sh
```

## STEP 04 --- Run the Installer

``` bash
bash Zertal.sh
```

The installer checks the project files, updates Termux package
information, installs the required packages, and copies the Fish
configuration and artwork into their destination directories.

**Important:** The installer does not enable automatic startup. Continue
with the activation steps below.

------------------------------------------------------------------------

# ◈ MIGRATION FROM ZERTAL V1

If you previously installed ZERTAL V1, disable its automatic startup
entry before enabling V2.

## STEP 05 --- Disable Previous Version

``` bash
sed -i '/^# ZERTAL_AUTO_START$/,/^[[:space:]]*fi[[:space:]]*$/d' ~/.bashrc
```

This removes the previous V1 startup block from `~/.bashrc`. It does not
uninstall the previous project or intentionally remove personal files.

If V1 was never installed, you can skip this step.

------------------------------------------------------------------------

# ◈ ACTIVATION

## STEP 06 --- Enable ZERTAL V2

``` bash
grep -q 'ZERTAL_TERMINAL2_AUTO_START' ~/.bashrc 2>/dev/null || printf '\n# ZERTAL_TERMINAL2_AUTO_START\nif [ -t 0 ] && [ -z "$ZERTAL_TERMINAL2_STARTED" ]; then\n  export ZERTAL_TERMINAL2_STARTED=1\n  exec "$PREFIX/bin/fish" --init-command "source '\''$HOME/.config/fish/Zertalv2.fish'\''"\nfi\n' >> ~/.bashrc
```

This adds the ZERTAL V2 startup configuration to `.bashrc`. It is
designed to avoid adding the same startup block more than once.

## STEP 07 --- Restart Termux

Close the current Termux session and open a new one.

On the first launch, ZERTAL asks you to enter a username. The username
is saved locally for subsequent sessions.

------------------------------------------------------------------------

# ◈ DIRECTORY STRUCTURE

``` text
Zertal-Terminal2/
│
├── assets/
│   └── skull.jpg
│
├── Zertal.sh
├── Zertalv2.fish
└── README.md
```

  File                 Purpose
  -------------------- -------------------------------
  `Zertal.sh`          Installation script
  `Zertalv2.fish`      Main Fish shell configuration
  `assets/skull.jpg`   Startup terminal artwork
  `README.md`          Project documentation

------------------------------------------------------------------------

# ◈ CONFIGURATION

ZERTAL stores its installed configuration under the Termux home
directory.

**Main Fish configuration**

``` text
~/.config/fish/Zertalv2.fish
```

**Assets directory**

``` text
~/.config/fish/assets/
```

**Startup artwork**

``` text
~/.config/fish/assets/skull.jpg
```

**Saved username**

``` text
~/.config/fish/zertal_name
```

### Customize the Fish configuration

``` bash
nano ~/.config/fish/Zertalv2.fish
```

### Change the saved username

``` bash
nano ~/.config/fish/zertal_name
```

Replace the existing value with your preferred username and save the
file.

### Replace the skull artwork

Use a replacement image named exactly `skull.jpg` and place it in the
repository's `assets/` directory before running the installer.

------------------------------------------------------------------------

# ◈ TROUBLESHOOTING

### Fish does not start

Check whether Fish is installed:

``` bash
command -v fish
```

Install it if necessary:

``` bash
pkg install fish -y
```

### Matrix animation is missing

``` bash
pkg install cmatrix -y
```

### Skull image does not appear

Check the installed image:

``` bash
ls ~/.config/fish/assets/skull.jpg
```

Check Chafa:

``` bash
chafa --version
```

Install it if necessary:

``` bash
pkg install chafa -y
```

If a shared-library error appears, update Termux packages:

``` bash
pkg update && pkg upgrade -y
```

### ZERTAL does not start automatically

Check the startup entry:

``` bash
grep -n 'ZERTAL_TERMINAL2_AUTO_START' ~/.bashrc
```

Check the Fish configuration:

``` bash
ls -l ~/.config/fish/Zertalv2.fish
```

If needed, repeat STEP 06.

### Username is not saved

``` bash
cat ~/.config/fish/zertal_name
```

If the file does not exist, ZERTAL will ask for your username again.

------------------------------------------------------------------------

# ◈ DISABLE ZERTAL V2

To disable automatic startup without removing the installed files:

``` bash
sed -i '/^# ZERTAL_TERMINAL2_AUTO_START$/,/^fi$/d' ~/.bashrc
```

Restart Termux to return to the default startup environment.

------------------------------------------------------------------------

# ◈ UNINSTALLATION

First disable automatic startup using the command above.

Then remove the installed ZERTAL V2 files:

``` bash
rm -f ~/.config/fish/Zertalv2.fish
rm -f ~/.config/fish/zertal_name
rm -f ~/.config/fish/assets/skull.jpg
rmdir ~/.config/fish/assets 2>/dev/null
```

This does not uninstall Fish, Chafa, CMatrix, or other Termux packages.
It also does not intentionally remove unrelated Fish configuration
files.

------------------------------------------------------------------------

# ◈ VERSION INFORMATION

  Property       Value
  -------------- ----------------------
  Project        ZERTAL TERMINAL
  Version        V2.0.1
  Developer      AHURA
  Platform       Termux
  Shell          Fish
  Languages      Bash / Fish
  Project type   Terminal Environment
  Distribution   GitHub

## ◈ PROJECT LINKS

-   **Current repository:** https://github.com/Ahora-ir/Zertal-Terminal2
-   **Previous version:** https://github.com/Ahora-ir/Zertal-Terminal

------------------------------------------------------------------------

# ◈ DEVELOPER

```{=html}
<p align="center">
```
`<strong>`{=html}AHURA`</strong>`{=html}`<br>`{=html}
`<strong>`{=html}AHURA / ZERTAL`</strong>`{=html}`<br>`{=html}
`<em>`{=html}Developer • Script
Creator`</em>`{=html}`<br>`{=html}`<br>`{=html} `<strong>`{=html}You see
the name, not the story.`</strong>`{=html}
```{=html}
</p>
```

------------------------------------------------------------------------

## ◈ LICENSE

No license has been specified yet. All rights remain with the project
author unless a license is added to this repository.

------------------------------------------------------------------------

```{=html}
<p align="center">
```
`<strong>`{=html}⚡ ZERTAL TERMINAL
V2.0.1`</strong>`{=html}`<br>`{=html} `<sub>`{=html}Built with identity.
Designed for the terminal.`</sub>`{=html}`<br>`{=html}`<br>`{=html}
`<strong>`{=html}AHURA / ZERTAL`</strong>`{=html}
```{=html}
</p>
```
