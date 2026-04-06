# Arch Linux WSL2 Setup - Quick Start

## Prerequisites
- WSL2 with Arch Linux installed
- Terminal/PowerShell access
- ~30-45 minutes

## Installation Steps

### 1. Download Script to Arch WSL2
From your Windows terminal:
```powershell
# Copy script to WSL2
wsl -d Arch -e bash -c "cd ~ && curl -O https://raw.githubusercontent.com/ki5lejham/arch-wsl2-setup/main/arch-linux-wsl2-setup.sh"

# Or manually copy the file
wsl -d Arch -e bash -c "cat > ~/arch-linux-wsl2-setup.sh" < arch-linux-wsl2-setup.sh
```

### 2. Run Setup
```bash
cd ~
chmod +x arch-linux-wsl2-setup.sh
sudo bash arch-linux-wsl2-setup.sh
```

### 3. Post-Installation
```bash
# Reboot WSL
exit
# From Windows:
wsl.exe --terminate Arch
wsl.exe -d Arch
```

### 4. Launch Hyprland
Choose Hyprland as your desktop environment at login.

### 5. Get Help
```bash
hypr-help              # View keybindings
dotfiles-manager       # Manage configuration
theme-switcher         # Change theme
```

## What Gets Installed

✅ Zsh + Starship + oh-my-zsh
✅ Hyprland + Waybar + Rofi + Dunst
✅ Python + Node.js + Go + Rust
✅ Git + LazyVim + Neovim + Nano
✅ Nmap + Metasploit + SQLMap + John + Hashcat + Aircrack-ng + Burpsuite + Wireshark + Ghidra + Radare2 + Volatility + Yara + Tcpdump + Nikto + Gobuster + Msfvenom + Searchsploit + Proxychains
✅ Yay (AUR helper)
✅ Flatpak + GNOME Software
✅ Firefox + Bitwarden + MPV + Spotify
✅ Theme switcher (Gruvbox/Dracula)
✅ Dotfiles manager
✅ Intel drivers + TLP + Thermald

## Default Keybindings

```
SUPER = Windows Key

SUPER + Return    → Terminal
SUPER + D         → App launcher
SUPER + F         → Firefox
SUPER + E         → File manager
SUPER + Q         → Close window
SUPER + H/L/K/J   → Focus (vim-style)
SUPER + 1-9       → Switch workspace
SUPER + SHIFT + 1-9 → Move window to workspace
```

See all bindings: `hypr-help`

## Common Commands

```bash
# View keybindings
hypr-help

# Manage dotfiles & add programs
dotfiles-manager

# Switch themes (Gruvbox/Dracula)
theme-switcher

# Install AUR packages
yay -S package-name

# Check system info
fastfetch

# Monitor resources
htop
btop

# Manage Flatpak apps
flatpak install flathub org.gnome.Software

# Start penetration testing
msfconsole
nmap -sV target.com
burpsuite &
```

## Troubleshooting

**Hyprland won't start:**
- Check if running in WSL2: `echo $WSL_INTEROP`
- View logs: `Hyprland -c ~/.config/hypr/hyprland.conf`

**Package not found:**
- Update: `sudo pacman -Syu`
- Search AUR: `yay -s package-name`

**Black Arch tools missing:**
- Repo is disabled after install to avoid conflicts
- Re-enable in `/etc/pacman.conf` if needed

**Can't add programs:**
- Run: `dotfiles-manager`
- Select option 1 to add new program/keybinding

## Next Steps

1. ✅ Run setup script
2. ✅ Reboot WSL
3. ✅ View keybindings: `hypr-help`
4. ✅ Customize: `dotfiles-manager`
5. ✅ Start developing or pentesting!

---

**Questions?** Check `/root/arch-linux-wsl2-setup.sh` for detailed comments and configuration options.
