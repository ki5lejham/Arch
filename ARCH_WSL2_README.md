# Arch Linux WSL2 Development & Pentesting Environment

Complete automated setup for Arch Linux on WSL2 with Hyprland desktop, Black Arch tools, and interactive dotfiles manager.

## Features

### Core Environment
- **Hyprland** - Modern Wayland window manager (optimized for Intel HD Graphics)
- **Zsh + Starship** - Powerful shell with modern prompt
- **Alacritty** - GPU-accelerated terminal emulator

### Development
- Python 3 + pip + venv
- Node.js + npm
- Go
- Rust + Cargo
- Git + LFS
- LazyVim + Nano + Neovim

### TUI Tools (Terminal-first)
- **lazygit** - Git client TUI
- **lazydocker** - Docker client TUI
- **nnn/ranger** - File managers
- **fastfetch** - System info
- **htop/btop** - Process monitoring
- **ncdu** - Disk usage
- **tldr** - Command documentation

### Pentesting (Black Arch - Top 20 Meta Tools)
- **nmap** - Network reconnaissance
- **metasploit** - Exploitation framework
- **sqlmap** - SQL injection
- **john/hashcat** - Password cracking
- **hydra** - Brute force
- **aircrack-ng** - Wireless security
- **burpsuite** - Web pentesting
- **wireshark** - Network analysis
- **ghidra** - Binary analysis
- **radare2** - Reverse engineering
- **volatility** - Memory forensics
- **yara** - Malware identification
- **tcpdump** - Packet capture
- **whois** - Domain lookup
- **nikto** - Web scanner
- **gobuster** - Directory brute force
- **msfvenom** - Payload generator
- **searchsploit** - Exploit search
- **proxychains** - Proxy utility

### Desktop & Theming
- **Waybar** - Status bar (clock, CPU, memory, battery, network)
- **Rofi** - Application launcher
- **Dunst** - Notifications
- **Gruvbox/Dracula** - Theme switcher
- **Papirus/Adwaita** - Icon themes

### System Management
- **yay** - AUR helper (access to 70,000+ community packages)
- **Flatpak** - Containerized applications (GNOME Software explorer)
- **Theme switcher** - Toggle between Gruvbox/Dracula
- **Dotfiles manager** - Interactive config tool (add programs, edit keybindings, etc.)

### Applications Included
- **Firefox** - Privacy-focused browser
- **Bitwarden** - Password manager
- **Thunar/PCManFM** - File managers
- **MPV** - Media player
- **Zathura** - PDF viewer
- **Spotify** - Music streaming (via Flatpak)
- **Proton Mail Bridge** - Email (manual setup)

### Hardware Optimization
- Intel HD Graphics drivers (Dell Inspiron 15-3567)
- TLP - Power management
- Thermald - Thermal management
- Optimized for WSL2

## Installation

### Prerequisites
- Arch Linux running on WSL2
- Root access
- ~30-45 minutes for initial setup

### Quick Start
```bash
chmod +x arch-linux-wsl2-setup.sh
sudo bash arch-linux-wsl2-setup.sh
```

The script will:
1. Update system
2. Install terminal + shell
3. Install development environments
4. Install system tools
5. Set up Hyprland desktop
6. Configure Waybar, Rofi, Dunst
7. Install AUR helper (yay)
8. Add Black Arch tools (then disable repo)
9. Install Flatpak + software explorer
10. Set up applications
11. Create theme switcher
12. Create keybindings help
13. Create dotfiles manager
14. Install fonts/icons
15. Optimize for Dell Inspiron

## Usage

### Launch Hyprland
After reboot, select Hyprland at login.

### View Keybindings
```bash
hypr-help
```

Output shows all default keybindings with `SUPER` (Windows key) as modifier.

### Manage Dotfiles
```bash
dotfiles-manager
```

Interactive menu to:
- Add new programs/shortcuts
- Edit Hyprland keybindings
- Switch themes
- Configure Waybar
- View installed programs

### Switch Themes
```bash
theme-switcher
```

Choose between:
1. **Gruvbox** - Warm, retro
2. **Dracula** - Dark, purple accents

### Key Default Keybindings

| Action | Keybinding |
|--------|-----------|
| Terminal | `SUPER + Return` |
| App launcher | `SUPER + D` |
| Firefox | `SUPER + F` |
| File manager | `SUPER + E` |
| Close window | `SUPER + Q` |
| Toggle float | `SUPER + V` |
| Focus left | `SUPER + H` |
| Focus right | `SUPER + L` |
| Focus up | `SUPER + K` |
| Focus down | `SUPER + J` |
| Workspace 1-9 | `SUPER + 1-9` |
| Move to workspace | `SUPER + SHIFT + 1-9` |

### Edit Keybindings Manually
```bash
nano ~/.config/hypr/hyprland.conf
```

Then reload:
```bash
hyprctl reload
```

## File Structure

```
~/.config/hypr/              # Hyprland main config
~/.config/waybar/            # Status bar config
~/.config/rofi/              # App launcher config
~/.config/dunst/             # Notifications config
~/.config/alacritty/         # Terminal config
~/.config/dotfiles-manager/  # Custom programs storage
~/.local/bin/                # Custom scripts
  ├── dotfiles-manager
  └── hypr-help
/usr/local/bin/
  ├── theme-switcher
  └── hypr-help
```

## Development Environments

All pre-installed:

### Python
```bash
python3 --version
pip install <package>
python3 -m venv venv
source venv/bin/activate
```

### Node.js
```bash
node --version
npm install <package>
```

### Go
```bash
go version
go run main.go
```

### Rust
```bash
rustc --version
cargo new project
```

## Pentesting Workflow

### Network Reconnaissance
```bash
nmap -sV target.com
whois target.com
```

### Web Penetration Testing
```bash
burpsuite &
nikto -h target.com
gobuster dir -u target.com -w wordlist.txt
sqlmap -u "http://target.com/page?id=1" --dbs
```

### Exploitation
```bash
msfconsole
# In msfconsole:
use exploit/windows/smb/ms17_010_eternalblue
set RHOSTS target.com
exploit
```

### Reverse Engineering
```bash
ghidra &                # GUI tool
radare2 binary_name     # TUI analysis
```

### Packet Analysis
```bash
tcpdump -i eth0 -n
wireshark &
```

### Password Testing
```bash
john hashes.txt --wordlist=wordlist.txt
hashcat -m 1000 hashes.txt wordlist.txt
hydra -l admin -P wordlist.txt ssh://target.com
```

## System Management

### Check System Info
```bash
fastfetch
```

### Monitor Resources
```bash
htop      # Interactive process monitor
btop      # Advanced resource monitor
ncdu ~    # Disk usage by directory
```

### Package Management

#### Pacman (Official)
```bash
sudo pacman -S package          # Install
sudo pacman -R package          # Remove
sudo pacman -Syu                # Update all
```

#### Yay (AUR)
```bash
yay -S aur-package              # Install from AUR
yay -R package                  # Remove
yay -Syu                        # Update all (including AUR)
```

#### Flatpak
```bash
flatpak install flathub package
flatpak run org.example.app
flatpak uninstall package
```

## Troubleshooting

### Hyprland won't launch
- Ensure Wayland is supported: `echo $XDG_SESSION_TYPE`
- Check logs: `Hyprland -c ~/.config/hypr/hyprland.conf`

### Black Arch tools not found
- Repository is disabled after install to avoid conflicts
- Re-enable if needed:
  ```bash
  sudo nano /etc/pacman.conf
  # Uncomment [blackarch] section
  sudo pacman -Syu
  ```

### Font rendering issues
- Rebuild font cache: `fc-cache -fv`

### Performance on Intel HD Graphics
- Intel drivers are installed
- Power management via TLP keeps battery healthy
- Disable animations if needed in Hyprland config

### WSL2 networking
- WSL2 uses automatic IP assignment
- Access from Windows: `wsl.exe hostname -I`

## Customization Examples

### Add New Program to Launcher
```bash
dotfiles-manager
# Select option 1: "Add new program/shortcut"
# Enter program name, command, and desired keybinding
```

### Create Custom Keybinding
```bash
nano ~/.config/hypr/hyprland.conf
# Add line like:
bind = $mainMod SHIFT, T, exec, thunar
# Reload:
hyprctl reload
```

### Change Color Scheme
```bash
theme-switcher
```

### Install AUR Package
```bash
yay -S package-name
```

## Performance Tips

- **Headless first** - Close unnecessary windows
- **TUI over GUI** - lazygit instead of GitKraken, lazydocker instead of Docker Desktop
- **Power management** - TLP automatically optimizes power
- **Lightweight apps** - Alacritty, Rofi, Dunst are minimal
- **Wayland native** - Hyprland uses Wayland for better performance

## Known Limitations on WSL2

- No audio by default (use host audio)
- No GPU acceleration (limited to Intel UHD)
- Clipboard sharing available via Windows integration
- X11 forwarding available for legacy apps

## Support & Resources

- **Hyprland Docs**: https://wiki.hyprland.org
- **Arch Wiki**: https://wiki.archlinux.org
- **Black Arch**: https://blackarch.org
- **Yay GitHub**: https://github.com/Jguer/yay

## License

Free to use, modify, and distribute.

---

**Happy hacking! Your Arch Linux WSL2 environment is ready.**
