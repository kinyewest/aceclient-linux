# Ace Client for Linux

Official Linux distribution of **Ace Client** (`x86_64`).

## Download & Install

Grab the latest release from [**Releases**](https://github.com/kinyewest/aceclient-linux/releases/latest):

### AppImage (Works on any Linux distro)
```bash
chmod +x Ace-Client-*-Linux.AppImage
./Ace-Client-*-Linux.AppImage
```

### Debian / Ubuntu (`.deb`)
```bash
sudo apt install ./Ace-Client-*-Linux.deb
```

### Standalone Binary
```bash
chmod +x ace-launcher-linux-x86_64
./ace-launcher-linux-x86_64
```

## Features
- Native Linux Tauri launcher with automatic Temurin Java runtime & Fabric setup
- Built-in Microsoft Sign-In & Mod Browser (Modrinth + CurseForge)
- In-Game Mod Menu (`Right Shift`), Custom Capes with 3D preview, Wavey Capes, Minimap, Freecam, Freelook, Fullbright, Item Physics, Shulker Preview, Schematics & more
- Synced Capes, Friends, DMs & Voice Calls

---
*Source code in this repository is AES-256-GCM encrypted. Official releases are compiled directly in isolated CI runners with LTO and symbol stripping enabled.*
