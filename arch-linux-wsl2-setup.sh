#!/bin/bash

##############################################################################
# Arch Linux WSL2 Development & Pentesting Setup
# 
# Comprehensive setup for Arch Linux on WSL2 with:
# - Hyprland desktop (Wayland)
# - Dotfiles manager with interactive configuration
# - Black Arch tools (top 20 meta exploits)
# - AUR support via yay
# - Flatpak + software explorer
# - Multiple dev environments
# - Theme switcher (Gruvbox/Dracula)
# - Keybindings help popup on boot
##############################################################################

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

##############################################################################
# LOGGING & ERROR HANDLING
##############################################################################

log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

error_exit() {
    log_error "$1"
    exit 1
}

check_root() {
    if [[ $EUID -ne 0 ]]; then
        error_exit "This script must be run as root. Use: sudo bash $0"
    fi
}

##############################################################################
# SYSTEM UPDATES & CORE SETUP
##############################################################################

update_system() {
    log_info "Updating Arch Linux system..."
    pacman -Syu --noconfirm || error_exit "Failed to update system"
    
    # Install base development tools
    pacman -S --noconfirm base-devel git curl wget vim nano || error_exit "Failed to install base tools"
    
    log_info "System updated"
}

##############################################################################
# TERMINAL & SHELL SETUP
##############################################################################

setup_terminal() {
    log_info "Setting up Zsh with oh-my-zsh and plugins..."
    
    # Install Zsh
    pacman -S --noconfirm zsh || error_exit "Failed to install Zsh"
    
    # Install oh-my-zsh
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended || log_warn "oh-my-zsh installation had issues"
    
    # Install Starship prompt (modern, fast)
    pacman -S --noconfirm starship || log_warn "Starship not available"
    
    # Install syntax highlighting plugin
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting 2>/dev/null || log_warn "Syntax highlighting already exists"
    
    # Install autosuggestions plugin
    git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions 2>/dev/null || log_warn "Autosuggestions already exists"
    
    # Install zsh-completions
    git clone https://github.com/zsh-users/zsh-completions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-completions 2>/dev/null || log_warn "Completions already exists"
    
    # Configure .zshrc with plugins and Starship
    if ! grep -q "zsh-syntax-highlighting" ~/.zshrc; then
        sed -i 's/plugins=(git)/plugins=(git zsh-syntax-highlighting zsh-autosuggestions zsh-completions)/g' ~/.zshrc
        echo "" >> ~/.zshrc
        echo "# Starship prompt" >> ~/.zshrc
        echo "eval \"\$(starship init zsh)\"" >> ~/.zshrc
        log_info "Enabled plugins and Starship in .zshrc"
    fi
    
    # Set Zsh as default shell
    chsh -s $(which zsh) || log_warn "Could not set Zsh as default shell"
    
    log_info "Zsh setup complete"
}

##############################################################################
# DEVELOPMENT ENVIRONMENTS
##############################################################################

setup_dev_environments() {
    log_info "Installing development environments..."
    
    # Python
    pacman -S --noconfirm python python-pip python-virtualenv || log_warn "Python setup incomplete"
    
    # Node.js
    pacman -S --noconfirm nodejs npm || log_warn "Node.js setup incomplete"
    
    # Go
    pacman -S --noconfirm go || log_warn "Go not available"
    
    # Rust
    pacman -S --noconfirm rustup || log_warn "Rust not available"
    if command -v rustup &> /dev/null; then
        rustup default stable || log_warn "Rust setup incomplete"
    fi
    
    # Git
    pacman -S --noconfirm git git-lfs || log_warn "Git setup incomplete"
    
    log_info "Development environments installed"
}

##############################################################################
# SYSTEM MONITORING & TUI TOOLS
##############################################################################

setup_system_tools() {
    log_info "Installing TUI system tools..."
    
    # System info
    pacman -S --noconfirm fastfetch || log_warn "fastfetch not available"
    
    # Process/resource monitoring
    pacman -S --noconfirm htop btop || log_warn "Monitoring tools incomplete"
    
    # Lazy tools
    pacman -S --noconfirm lazygit || log_warn "lazygit not available"
    
    # File managers
    pacman -S --noconfirm nnn ranger || log_warn "File managers incomplete"
    
    # Disk utilities
    pacman -S --noconfirm ncdu tldr || log_warn "Disk utilities incomplete"
    
    # Editors
    pacman -S --noconfirm neovim nano || log_warn "Editor setup incomplete"
    
    # Terminal multiplexer
    pacman -S --noconfirm tmux || log_warn "tmux not available"
    
    # Network tools
    pacman -S --noconfirm net-tools dnsutils traceroute mtr || log_warn "Network tools incomplete"
    
    # System utilities
    pacman -S --noconfirm neofetch inxi lsb-release || log_warn "System utilities incomplete"
    
    log_info "TUI system tools installed"
}

##############################################################################
# WAYLAND & HYPRLAND SETUP
##############################################################################

setup_hyprland() {
    log_info "Installing Hyprland and dependencies..."
    
    # Wayland core
    pacman -S --noconfirm wayland wayland-protocols || log_warn "Wayland incomplete"
    
    # Hyprland window manager
    pacman -S --noconfirm hyprland || log_warn "Hyprland not available"
    
    # Essential Hyprland tools
    pacman -S --noconfirm waybar dunst rofi || log_warn "Hyprland tools incomplete"
    
    # Display/input management
    pacman -S --noconfirm libinput xdg-desktop-portal-hyprland || log_warn "Display management incomplete"
    
    # Screenshot/screen recording
    pacman -S --noconfirm grim slurp wl-clipboard || log_warn "Screenshot tools incomplete"
    
    # Polkit for permissions
    pacman -S --noconfirm polkit polkit-kde-agent || log_warn "Polkit incomplete"
    
    log_info "Hyprland installed"
}

##############################################################################
# HYPRLAND DOTFILES CONFIGURATION
##############################################################################

setup_hyprland_dotfiles() {
    log_info "Creating Hyprland dotfiles configuration..."
    
    # Create config directories
    mkdir -p ~/.config/hypr
    mkdir -p ~/.config/waybar
    mkdir -p ~/.config/rofi
    mkdir -p ~/.config/dunst
    
    # Create Hyprland main config
    cat > ~/.config/hypr/hyprland.conf << 'HYPREOF'
# Hyprland Configuration
# Generated by Arch setup script

monitor=,preferred,auto,auto

exec-once = dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP
exec-once = systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP
exec-once = /usr/lib/polkit-kde-agent-1
exec-once = waybar
exec-once = dunst

# Environment variables
env = XCURSOR_SIZE,24
env = XCURSOR_THEME,Adwaita

input {
    kb_layout = us
    kb_variant =
    kb_model =
    kb_options =
    kb_rules =
    
    follow_mouse = 1
    mouse_refocus = true
    sensitivity = 0
}

general {
    gaps_in = 8
    gaps_out = 16
    border_size = 2
    col.active_border = rgba(89ee89ff) rgba(ff89e9ff) 45deg
    col.inactive_border = rgba(595959aa)
    
    layout = dwindle
    allow_tearing = false
}

decoration {
    rounding = 10
    
    blur {
        enabled = true
        size = 3
        passes = 1
    }
    
    drop_shadow = yes
    shadow_range = 4
    shadow_render_power = 3
    col.shadow = rgba(1a1a1aee)
}

animations {
    enabled = yes
    
    bezier = myBezier, 0.05, 0.9, 0.1, 1.05
    
    animation = windows, 1, 10, myBezier
    animation = windowsOut, 1, 10, default, popin 80%
    animation = border, 1, 10, default
    animation = borderangle, 1, 10, default
    animation = fade, 1, 10, default
    animation = workspaces, 1, 6, default
}

dwindle {
    pseudotile = yes
    preserve_split = yes
}

master {
    new_status = master
}

gestures {
    workspace_swipe = off
}

# Keybindings
$mainMod = SUPER

# Program launchers
bind = $mainMod, Return, exec, alacritty
bind = $mainMod, D, exec, rofi -show drun -theme gruvbox-dark
bind = $mainMod, F, exec, firefox
bind = $mainMod, E, exec, nnn

# Window management
bind = $mainMod, Q, killactive,
bind = $mainMod, M, exit,
bind = $mainMod, V, togglefloating,
bind = $mainMod, P, pseudo, dwindle
bind = $mainMod, J, togglesplit, dwindle

# Focus movement (vim-style)
bind = $mainMod, H, movefocus, l
bind = $mainMod, L, movefocus, r
bind = $mainMod, K, movefocus, u
bind = $mainMod, J, movefocus, d

# Workspace switching (1-10)
bind = $mainMod, 1, workspace, 1
bind = $mainMod, 2, workspace, 2
bind = $mainMod, 3, workspace, 3
bind = $mainMod, 4, workspace, 4
bind = $mainMod, 5, workspace, 5
bind = $mainMod, 6, workspace, 6
bind = $mainMod, 7, workspace, 7
bind = $mainMod, 8, workspace, 8
bind = $mainMod, 9, workspace, 9
bind = $mainMod, 0, workspace, 10

# Move windows to workspace
bind = $mainMod SHIFT, 1, movetoworkspace, 1
bind = $mainMod SHIFT, 2, movetoworkspace, 2
bind = $mainMod SHIFT, 3, movetoworkspace, 3
bind = $mainMod SHIFT, 4, movetoworkspace, 4
bind = $mainMod SHIFT, 5, movetoworkspace, 5
bind = $mainMod SHIFT, 6, movetoworkspace, 6
bind = $mainMod SHIFT, 7, movetoworkspace, 7
bind = $mainMod SHIFT, 8, movetoworkspace, 8
bind = $mainMod SHIFT, 9, movetoworkspace, 9
bind = $mainMod SHIFT, 0, movetoworkspace, 10

# Mouse bindings
bindm = $mainMod, mouse:272, movewindow
bindm = $mainMod, mouse:273, resizewindow

# Volume and brightness (if hardware supports)
bind = , XF86AudioRaiseVolume, exec, pactl set-sink-volume @DEFAULT_SINK@ +5%
bind = , XF86AudioLowerVolume, exec, pactl set-sink-volume @DEFAULT_SINK@ -5%
bind = , XF86AudioMute, exec, pactl set-sink-mute @DEFAULT_SINK@ toggle
bind = , XF86MonBrightnessUp, exec, brightnessctl set +5%
bind = , XF86MonBrightnessDown, exec, brightnessctl set 5%-

HYPREOF
    
    log_info "Hyprland config created"
}

##############################################################################
# WAYBAR CONFIGURATION
##############################################################################

setup_waybar() {
    log_info "Configuring Waybar status bar..."
    
    cat > ~/.config/waybar/config << 'WAYBAREOF'
{
    "layer": "top",
    "position": "top",
    "height": 30,
    "modules-left": ["hyprland/workspaces", "hyprland/submap"],
    "modules-center": ["clock"],
    "modules-right": ["pulseaudio", "network", "cpu", "memory", "temperature", "battery"],
    
    "hyprland/workspaces": {
        "format": "{name}",
        "on-click": "activate"
    },
    
    "clock": {
        "format": "{:%H:%M %a %d-%m-%Y}",
        "tooltip-format": "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>",
        "calendar": {
            "mode-mon-col": 3,
            "weeks-pos": "right",
            "on-scroll": 1,
            "on-click-right": "mode",
            "format": {
                "months": "<span color='#ffead3'><b>{}</b></span>",
                "days": "<span color='#ecc6d9'><b>{}</b></span>",
                "weeks": "<span color='#99ffda'><b>W{}</b></span>",
                "weekdays": "<span color='#ffcc6d'><b>{}</b></span>",
                "today": "<span color='#ff6e6e'><b><u>{}</u></b></span>"
            }
        }
    },
    
    "cpu": {
        "format": " {usage}%",
        "interval": 1
    },
    
    "memory": {
        "format": "󰍛 {}%"
    },
    
    "temperature": {
        "critical-threshold": 80,
        "format": "{temperatureC}°C"
    },
    
    "battery": {
        "states": {
            "good": 80,
            "warning": 30,
            "critical": 15
        },
        "format": "{icon} {capacity}%",
        "format-charging": " {capacity}%",
        "format-plugged": " {capacity}%",
        "format-alt": "{time} {icon}",
        "format-icons": ["", "", "", "", ""]
    },
    
    "network": {
        "format-wifi": " {essid}",
        "format-ethernet": " {ipaddr}/{cidr}",
        "format-disconnected": "⚠ Disconnected"
    },
    
    "pulseaudio": {
        "format": "{icon} {volume}%",
        "format-muted": "󰝟 Muted",
        "format-icons": {
            "headphone": "",
            "hands-free": "",
            "headset": "",
            "phone": "",
            "portable": "",
            "car": "",
            "default": ["", "", ""]
        },
        "on-click": "pavucontrol"
    }
}
WAYBAREOF
    
    cat > ~/.config/waybar/style.css << 'WAYBARSTYLEEOF'
* {
    border: none;
    border-radius: 0;
    font-family: "FiraCode Nerd Font", monospace;
    font-size: 13px;
    min-height: 0;
}

window#waybar {
    background-color: rgba(30, 30, 46, 0.9);
    color: #cdd6f4;
    transition-property: background-color;
    transition-duration: .5s;
}

window#waybar.hidden {
    opacity: 0.2;
}

window#waybar.terminalfocused {
    background-color: #1e1e2e;
}

#workspaces {
    background: transparent;
}

#workspaces button {
    all: initial;
    color: #89dceb;
    margin: 0 5px;
}

#workspaces button.active {
    all: initial;
    color: #a6e3a1;
    margin: 0 5px;
    background-color: rgba(166, 227, 161, 0.2);
    border-radius: 5px;
    padding: 0 8px;
}

#clock,
#cpu,
#memory,
#temperature,
#battery,
#network,
#pulseaudio {
    background: rgba(49, 50, 68, 0.5);
    color: #cdd6f4;
    padding: 0 10px;
    margin: 5px 0;
    border-radius: 5px;
}

WAYBARSTYLEEOF
    
    log_info "Waybar configured"
}

##############################################################################
# ROFI APPLICATION LAUNCHER
##############################################################################

setup_rofi() {
    log_info "Configuring Rofi launcher..."
    
    mkdir -p ~/.config/rofi/themes
    
    cat > ~/.config/rofi/config.rasi << 'ROFIEF'
configuration {
    modi: "drun,run,window";
    font: "FiraCode Nerd Font 12";
    theme: "gruvbox-dark";
    drun-display-format: "{icon} {name}";
    window-format: "{w} · {c} · {t}";
}

@theme "gruvbox-dark"
ROFIEF
    
    log_info "Rofi configured"
}

##############################################################################
# DUNST NOTIFICATIONS
##############################################################################

setup_dunst() {
    log_info "Configuring Dunst notification daemon..."
    
    mkdir -p ~/.config/dunst
    
    cat > ~/.config/dunst/dunstrc << 'DUNSTEOF'
[global]
    monitor = 0
    follow = mouse
    geometry = "300x5-30+20"
    indicate_hidden = yes
    shrink = no
    transparency = 10
    notification_height = 0
    separator_height = 2
    padding = 8
    horizontal_padding = 8
    frame_width = 3
    frame_color = "#89b482"
    separator_color = "#504945"
    sort = yes
    idle_threshold = 120
    font = FiraCode Nerd Font 10
    line_height = 0
    markup = full
    format = "<b>%s</b>\n%b"
    alignment = left
    show_age_threshold = 60
    word_wrap = yes
    ignore_newline = no
    stack_duplicates = true
    hide_duplicate_count = false
    show_indicators = yes

[urgency_low]
    background = "#282828"
    foreground = "#a89984"
    timeout = 10

[urgency_normal]
    background = "#3c3836"
    foreground = "#d4af37"
    timeout = 10

[urgency_critical]
    background = "#cc241d"
    foreground = "#ebdbb2"
    timeout = 0

DUNSTEOF
    
    log_info "Dunst configured"
}

##############################################################################
# TERMINAL EMULATOR (ALACRITTY)
##############################################################################

setup_terminal_emulator() {
    log_info "Installing and configuring Alacritty..."
    
    pacman -S --noconfirm alacritty || log_warn "Alacritty not available"
    
    mkdir -p ~/.config/alacritty
    
    cat > ~/.config/alacritty/alacritty.toml << 'ALACRITTYEOF'
[env]
TERM = "alacritty"

[window]
opacity = 0.95
padding = { x = 10, y = 10 }
decorations = "full"

[font]
normal = { family = "FiraCode Nerd Font", style = "Regular" }
size = 11

[colors.primary]
background = "#282828"
foreground = "#ebdbb2"

[colors.normal]
black   = "#282828"
red     = "#cc241d"
green   = "#98971a"
yellow  = "#d79921"
blue    = "#458588"
magenta = "#b16286"
cyan    = "#689d6a"
white   = "#a89984"

[colors.bright]
black   = "#928374"
red     = "#fb4934"
green   = "#b8bb26"
yellow  = "#fabd2f"
blue    = "#83a598"
magenta = "#d3869b"
cyan    = "#8ec07c"
white   = "#ebdbb2"

ALACRITTYEOF
    
    log_info "Alacritty configured"
}

##############################################################################
# AUR HELPER (YAY)
##############################################################################

setup_yay() {
    log_info "Installing yay AUR helper..."
    
    # Create temp directory for yay build
    mkdir -p /tmp/yay-build
    cd /tmp/yay-build
    
    # Clone yay repo
    git clone https://aur.archlinux.org/yay.git || log_warn "yay clone failed"
    cd yay
    
    # Build and install (non-root)
    sudo -u $(logname) makepkg -si --noconfirm 2>/dev/null || log_warn "yay build failed"
    
    cd /
    rm -rf /tmp/yay-build
    
    log_info "yay installed"
}

##############################################################################
# BLACK ARCH PENETRATION TESTING TOOLS
##############################################################################

setup_black_arch() {
    log_info "Adding Black Arch repository..."
    
    # Download and install Black Arch keyring
    curl https://blackarch.org/strap.sh | bash 2>/dev/null || log_warn "Black Arch installation had issues"
    
    log_info "Installing Black Arch tools (top 20 meta exploits)..."
    
    # Top 20 meta penetration testing tools
    local ba_tools=(
        "nmap"                    # Network reconnaissance
        "metasploit"              # Exploitation framework
        "sqlmap"                  # SQL injection
        "john"                    # Password cracking
        "hashcat"                 # GPU password cracking
        "hydra"                   # Brute force attacks
        "aircrack-ng"             # Wireless security
        "burpsuite"               # Web penetration testing
        "wireshark"               # Network protocol analyzer
        "ghidra"                  # Binary analysis/reverse engineering
        "radare2"                 # Reverse engineering framework
        "volatility"              # Memory forensics
        "yara"                    # Malware identification
        "tcpdump"                 # Packet capture
        "whois"                   # Domain lookup
        "nikto"                   # Web server scanner
        "gobuster"                # Directory brute forcing
        "msfvenom"                # Metasploit payload generator
        "searchsploit"            # Exploit search
        "proxychains"             # Proxy chain utility
    )
    
    for tool in "${ba_tools[@]}"; do
        pacman -S --noconfirm blackarch/$tool 2>/dev/null || log_warn "$tool not available in Black Arch"
    done
    
    # Disable Black Arch repo to avoid conflicts
    log_info "Disabling Black Arch repository to avoid conflicts..."
    if [ -f /etc/pacman.conf ]; then
        sed -i '/\[blackarch\]/,/Include = \/etc\/pacman.d\/blackarch-mirrorlist/s/^/#/' /etc/pacman.conf
        log_info "Black Arch repo disabled"
    fi
}

##############################################################################
# FLATPAK & SOFTWARE EXPLORER
##############################################################################

setup_flatpak() {
    log_info "Installing Flatpak and software explorer..."
    
    pacman -S --noconfirm flatpak || log_warn "Flatpak not available"
    
    # Add Flathub repository
    flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo 2>/dev/null || log_warn "Flathub setup incomplete"
    
    # Install GNOME Software (works on Wayland)
    flatpak install -y flathub org.gnome.Software 2>/dev/null || log_warn "GNOME Software not available"
    
    log_info "Flatpak configured"
}

##############################################################################
# APPLICATIONS & UTILITIES
##############################################################################

setup_applications() {
    log_info "Installing essential applications..."
    
    # Browsers
    pacman -S --noconfirm firefox || log_warn "Firefox not available"
    
    # File managers
    pacman -S --noconfirm thunar pcmanfm-qt || log_warn "File managers not available"
    
    # Text editors (already have nano/vim)
    # Password manager
    pacman -S --noconfirm bitwarden || log_warn "Bitwarden not available"
    
    # Git GUI (optional)
    pacman -S --noconfirm gitg || log_warn "GitG not available"
    
    # Media players
    pacman -S --noconfirm mpv || log_warn "MPV not available"
    
    # Screenshot tools (already installed with Hyprland)
    
    # PDF viewer
    pacman -S --noconfirm zathura || log_warn "Zathura not available"
    
    # Archive manager
    pacman -S --noconfirm file-roller || log_warn "File-roller not available"
    
    # System monitor
    pacman -S --noconfirm gnome-system-monitor || log_warn "System monitor not available"
    
    log_info "Applications installed"
}

##############################################################################
# THEME SWITCHER
##############################################################################

setup_theme_switcher() {
    log_info "Creating theme switcher..."
    
    cat > /usr/local/bin/theme-switcher << 'THEMESWITCHEOF'
#!/bin/bash

# Theme switcher for Gruvbox and Dracula

THEMES_DIR="$HOME/.config/themes"
mkdir -p "$THEMES_DIR"

current_theme=$(cat "$THEMES_DIR/current-theme" 2>/dev/null || echo "gruvbox")

echo "Current theme: $current_theme"
echo ""
echo "1) Gruvbox (Dark)"
echo "2) Dracula"
echo ""
read -p "Select theme [1-2]: " choice

case $choice in
    1)
        new_theme="gruvbox"
        ;;
    2)
        new_theme="dracula"
        ;;
    *)
        echo "Invalid selection"
        exit 1
        ;;
esac

echo "$new_theme" > "$THEMES_DIR/current-theme"

# Apply theme to Hyprland config
case $new_theme in
    gruvbox)
        # Gruvbox colors
        BORDER_ACTIVE="rgba(184ee64ff) rgba(254be2aff) 45deg"
        BORDER_INACTIVE="rgba(80808099)"
        BG_PRIMARY="282828"
        BG_SECONDARY="3c3836"
        FG_PRIMARY="ebdbb2"
        ;;
    dracula)
        # Dracula colors
        BORDER_ACTIVE="rgba(189ff57ff) rgba(ff79c6ff) 45deg"
        BORDER_INACTIVE="rgba(98989899)"
        BG_PRIMARY="282a36"
        BG_SECONDARY="44475a"
        FG_PRIMARY="f8f8f2"
        ;;
esac

# Update Hyprland config
sed -i "s/col.active_border = .*/col.active_border = $BORDER_ACTIVE/" ~/.config/hypr/hyprland.conf
sed -i "s/col.inactive_border = .*/col.inactive_border = $BORDER_INACTIVE/" ~/.config/hypr/hyprland.conf

echo "Theme changed to $new_theme"
echo "Reload Hyprland with: hyprctl reload"
THEMESWITCHEOF
    
    chmod +x /usr/local/bin/theme-switcher
    
    log_info "Theme switcher installed"
}

##############################################################################
# KEYBINDINGS HELP POPUP
##############################################################################

setup_keybindings_popup() {
    log_info "Creating keybindings help system..."
    
    mkdir -p ~/.config/hypr
    
    cat > /usr/local/bin/hypr-help << 'HELPEOF'
#!/bin/bash

# Hyprland Keybindings Help

echo ""
echo "=========================================="
echo "   Hyprland Keybindings"
echo "=========================================="
echo ""
echo "SUPER = Windows/Command Key"
echo ""
echo "PROGRAM LAUNCHERS:"
echo "  SUPER + Return    → Terminal (Alacritty)"
echo "  SUPER + D         → Application menu (Rofi)"
echo "  SUPER + F         → Firefox browser"
echo "  SUPER + E         → File manager (nnn)"
echo ""
echo "WINDOW MANAGEMENT:"
echo "  SUPER + Q         → Close window"
echo "  SUPER + M         → Exit Hyprland"
echo "  SUPER + V         → Toggle floating window"
echo "  SUPER + P         → Pseudo tile window"
echo "  SUPER + J         → Toggle split"
echo ""
echo "WINDOW FOCUS (Vim-style):"
echo "  SUPER + H         → Focus left"
echo "  SUPER + L         → Focus right"
echo "  SUPER + K         → Focus up"
echo "  SUPER + J         → Focus down"
echo ""
echo "WORKSPACES:"
echo "  SUPER + 1-9       → Switch to workspace"
echo "  SUPER + SHIFT + 1-9 → Move window to workspace"
echo ""
echo "MULTIMEDIA:"
echo "  Volume Up/Down    → Adjust volume"
echo "  Mute              → Toggle mute"
echo "  Brightness +/-    → Adjust screen brightness"
echo ""
echo "=========================================="
echo ""
echo "Edit keybindings in: ~/.config/hypr/hyprland.conf"
echo "Reload config: hyprctl reload"
echo ""
HELPEOF
    
    chmod +x /usr/local/bin/hypr-help
    
    # Add to .zshrc to show on first login
    if ! grep -q "hypr-help" ~/.zshrc; then
        echo "" >> ~/.zshrc
        echo "# Show Hyprland help on startup (comment out after you learn keybindings)" >> ~/.zshrc
        echo "# hypr-help" >> ~/.zshrc
    fi
    
    log_info "Keybindings help system created"
}

##############################################################################
# DOTFILES MANAGER
##############################################################################

setup_dotfiles_manager() {
    log_info "Creating interactive dotfiles manager..."
    
    mkdir -p ~/.config/dotfiles-manager
    
    cat > ~/.local/bin/dotfiles-manager << 'DOTFILESEOF'
#!/bin/bash

# Interactive Dotfiles Manager

DOTFILES_DIR="$HOME/.config/dotfiles-manager"
mkdir -p "$DOTFILES_DIR"

show_menu() {
    echo ""
    echo "╔════════════════════════════════════╗"
    echo "║  Dotfiles Manager                  ║"
    echo "╚════════════════════════════════════╝"
    echo ""
    echo "1) Add new program/shortcut"
    echo "2) Edit Hyprland keybindings"
    echo "3) Edit theme settings"
    echo "4) Edit Waybar configuration"
    echo "5) View current programs"
    echo "6) Exit"
    echo ""
    read -p "Select option [1-6]: " choice
    
    case $choice in
        1)
            add_program
            ;;
        2)
            edit_keybindings
            ;;
        3)
            edit_theme
            ;;
        4)
            edit_waybar
            ;;
        5)
            view_programs
            ;;
        6)
            echo "Exiting..."
            exit 0
            ;;
        *)
            echo "Invalid selection"
            show_menu
            ;;
    esac
}

add_program() {
    echo ""
    read -p "Program name: " prog_name
    read -p "Launch command: " prog_cmd
    read -p "Keybinding (e.g., SUPER + U): " prog_bind
    
    echo "$prog_name|$prog_cmd" >> "$DOTFILES_DIR/programs.txt"
    
    # Add to Hyprland config
    echo "bind = $prog_bind, exec, $prog_cmd" >> ~/.config/hypr/hyprland.conf
    
    echo "Program added! Reload Hyprland: hyprctl reload"
    show_menu
}

edit_keybindings() {
    nano ~/.config/hypr/hyprland.conf
    show_menu
}

edit_theme() {
    theme-switcher
    show_menu
}

edit_waybar() {
    nano ~/.config/waybar/config
    echo "Reload Waybar to apply changes"
    show_menu
}

view_programs() {
    echo ""
    echo "Configured programs:"
    if [ -f "$DOTFILES_DIR/programs.txt" ]; then
        cat "$DOTFILES_DIR/programs.txt"
    else
        echo "No custom programs configured yet"
    fi
    show_menu
}

show_menu
DOTFILESEOF
    
    chmod +x ~/.local/bin/dotfiles-manager
    mkdir -p ~/.local/bin
    
    log_info "Dotfiles manager installed at ~/.local/bin/dotfiles-manager"
}

##############################################################################
# FONTS & ICONS
##############################################################################

setup_fonts_icons() {
    log_info "Installing fonts and icons..."
    
    # Nerd fonts for terminal
    pacman -S --noconfirm noto-fonts-cjk noto-fonts-emoji noto-fonts || log_warn "System fonts incomplete"
    
    # Fira Code for code/terminal
    pacman -S --noconfirm ttf-firacode || log_warn "Fira Code not available"
    
    # Install icon themes
    pacman -S --noconfirm papirus-icon-theme adwaita-icon-theme || log_warn "Icon themes incomplete"
    
    # Sweet Paranoia icons (from AUR if possible)
    # yay -S --noconfirm sweet-cursor-theme || log_warn "Sweet cursors not available"
    
    # Neon Candy icons
    # Note: May need manual installation from AUR
    # yay -S --noconfirm neon-candy-icons || log_warn "Neon Candy icons not available"
    
    log_info "Fonts and icons installed"
}

##############################################################################
# SYSTEM OPTIMIZATION FOR DELL INSPIRON
##############################################################################

setup_system_optimization() {
    log_info "Optimizing for Dell Inspiron 15-3567 (Intel HD Graphics)..."
    
    # Install Intel drivers
    pacman -S --noconfirm xf86-video-intel intel-media-driver || log_warn "Intel drivers incomplete"
    
    # Power management
    pacman -S --noconfirm tlp tlp-ui || log_warn "Power management incomplete"
    systemctl enable --now tlpd 2>/dev/null || log_warn "TLP daemon not started"
    
    # Thermal management
    pacman -S --noconfirm thermald || log_warn "thermald not available"
    systemctl enable --now thermald 2>/dev/null || log_warn "Thermal daemon not started"
    
    log_info "System optimization complete"
}

##############################################################################
# MAIL & MUSIC
##############################################################################

setup_mail_music() {
    log_info "Setting up mail and music..."
    
    # Proton Mail Bridge
    # Note: May need manual setup from protonmail-bridge-beta in AUR
    # yay -S --noconfirm proton-mail-bridge || log_warn "Proton Mail Bridge not available"
    
    # Spotify
    pacman -S --noconfirm spotify || flatpak install -y flathub com.spotify.Client 2>/dev/null || log_warn "Spotify not available"
    
    # Terminal music player (alternative)
    pacman -S --noconfirm ncmpcpp mpd || log_warn "Terminal music player not available"
    
    log_info "Mail and music setup complete"
}

##############################################################################
# FINAL SETUP & CLEANUP
##############################################################################

final_setup() {
    log_info "Running final configuration..."
    
    # Create user bin directory
    mkdir -p ~/.local/bin
    
    # Update locale
    locale-gen 2>/dev/null || true
    
    # Clean cache
    pacman -Sc --noconfirm || log_warn "Cache cleaning failed"
    
    log_info "Setup complete!"
    echo ""
    log_info "Next steps:"
    echo "  1. Reboot system"
    echo "  2. Launch Hyprland at login"
    echo "  3. View keybindings: hypr-help"
    echo "  4. Customize dotfiles: dotfiles-manager"
    echo "  5. Switch themes: theme-switcher"
    echo ""
    log_info "Default keybinding: SUPER (Windows key)"
    log_info "Terminal: SUPER + Return"
    log_info "App launcher: SUPER + D"
}

##############################################################################
# MAIN EXECUTION
##############################################################################

main() {
    log_info "Starting Arch Linux WSL2 Setup"
    check_root
    
    update_system
    setup_terminal
    setup_dev_environments
    setup_system_tools
    setup_hyprland
    setup_hyprland_dotfiles
    setup_waybar
    setup_rofi
    setup_dunst
    setup_terminal_emulator
    setup_yay
    setup_black_arch
    setup_flatpak
    setup_applications
    setup_theme_switcher
    setup_keybindings_popup
    setup_dotfiles_manager
    setup_fonts_icons
    setup_system_optimization
    setup_mail_music
    
    final_setup
}

# Run main
main
