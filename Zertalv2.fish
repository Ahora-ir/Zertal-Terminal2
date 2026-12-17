
# ============================================================
# ZERTAL TERMINAL
# Version  : V2.0.1
# Developer: AHURA
# Shell    : Fish
# ============================================================

# ------------------------------------------------------------
# Colors
# ------------------------------------------------------------

set -g ZERTAL_WHITE (set_color --bold white)
set -g ZERTAL_RED (set_color --bold red)
set -g ZERTAL_CYAN (set_color --bold cyan)
set -g ZERTAL_GREEN (set_color --bold green)
set -g ZERTAL_RESET (set_color normal)

# ------------------------------------------------------------
# Typewriter
# ------------------------------------------------------------

function zertal_typewriter
    set -l message "$argv"
    for char in (string split '' -- "$message")
        printf '%s' "$char"
        sleep 0.018
    end
    printf '\n'
end

# ------------------------------------------------------------
# Matrix startup
# ------------------------------------------------------------

function zertal_matrix
    if type -q cmatrix
        cmatrix -C white -b -u 2 -s
        printf '\n'
        read -P "Press Enter to continue..."
    end
end

# ------------------------------------------------------------
# First run username
# ------------------------------------------------------------

function zertal_first_run
    set -l name_file "$HOME/.config/fish/zertal_name"

    if not test -f "$name_file"
        clear
        printf '\n'
        printf '%s' "$ZERTAL_CYAN"
        zertal_typewriter "Welcome to ZERTAL TERMINAL"
        printf '%s' "$ZERTAL_RESET"
        printf '\n'

        read -P "Enter your name: " user_name

        if test -z "$user_name"
            set user_name "AHURA"
        end

        mkdir -p "$HOME/.config/fish"
        printf '%s\n' "$user_name" > "$name_file"

        printf '\n'
        zertal_typewriter "Configuration completed."
        sleep 1
    end
end

# ------------------------------------------------------------
# System information
# ------------------------------------------------------------

function zertal_get_info
    set -l username "USER"

    if test -f "$HOME/.config/fish/zertal_name"
        set username (cat "$HOME/.config/fish/zertal_name")
    end

    set -l manufacturer (getprop ro.product.manufacturer 2>/dev/null)
    set -l model (getprop ro.product.model 2>/dev/null)
    set -l android_version (getprop ro.build.version.release 2>/dev/null)
    set -l architecture (uname -m)
    set -l kernel (uname -r)

    test -n "$manufacturer"; or set manufacturer "Unknown"
    test -n "$model"; or set model "Unknown"
    test -n "$android_version"; or set android_version "Unknown"

    printf '        TERMINAL ENVIRONMENT  |  V2.0.1\n'
    printf '                  AHURA / ZERTAL\n'
    printf '\n'
    printf '        TOOL       : ZERTAL TERMINAL\n'
    printf '        DEVELOPER  : AHURA\n'
    printf '        USER       : %s\n' "$username"
    printf '        PLATFORM   : Termux\n'
    printf '        SHELL      : Fish\n'
    printf '        DEVICE     : %s %s\n' "$manufacturer" "$model"
    printf '        ANDROID    : %s\n' "$android_version"
    printf '        ARCH       : %s\n' "$architecture"
    printf '        KERNEL     : %s\n' "$kernel"
end

# ------------------------------------------------------------
# Logo and skull banner
# ------------------------------------------------------------

function zertal_show_banner
    set -l skull "$HOME/.config/fish/assets/skull.jpg"

    if not test -f "$skull"
        printf '%s[ERROR] Skull image not found.%s\n' "$ZERTAL_RED" "$ZERTAL_RESET"
        return
    end

    if not type -q chafa
        printf '%s[ERROR] chafa is not installed.%s\n' "$ZERTAL_RED" "$ZERTAL_RESET"
        return
    end

    set -l skull_tmp (mktemp)
    set -l info_tmp (mktemp)

    chafa --colors=full --size=40x25 "$skull" > "$skull_tmp"

    begin
        printf '\n\n'
        printf '███████╗███████╗██████╗ ████████╗ █████╗ ██╗\n'
        printf '╚══███╔╝██╔════╝██╔══██╗╚══██╔══╝██╔══██╗██║\n'
        printf '  ███╔╝ █████╗  ██████╔╝   ██║   ███████║██║\n'
        printf ' ███╔╝  ██╔══╝  ██╔══██╗   ██║   ██╔══██║██║\n'
        printf '███████╗███████╗██║  ██║   ██║   ██║  ██║███████╗\n'
        printf '╚══════╝╚══════╝╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝╚══════╝\n'
        printf '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'
        zertal_get_info
    end > "$info_tmp"

    paste -d ' ' "$skull_tmp" "$info_tmp"

    rm -f "$skull_tmp" "$info_tmp"
end

# ------------------------------------------------------------
# Startup greeting
# ------------------------------------------------------------

function fish_greeting
    clear
    zertal_matrix
    clear
    zertal_first_run
    clear
    zertal_show_banner
    printf '\n'
end

# ------------------------------------------------------------
# Custom prompt
# ------------------------------------------------------------

function fish_prompt
    set -l current_time (date '+%H:%M:%S')
    set -l current_path (prompt_pwd)

    printf '\n\n'
    printf '%s┌──(Zertal)-[%s%s%s]\n' \
        "$ZERTAL_WHITE" "$ZERTAL_RED" "$current_path" "$ZERTAL_WHITE"

    printf '%s├──[%s]\n' "$ZERTAL_WHITE" "$current_time"
    printf '%s└─> %s' "$ZERTAL_WHITE" "$ZERTAL_RESET"
end
