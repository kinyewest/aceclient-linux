# Ace Client for Linux

Official Linux distribution of **Ace Client (`rv1`)** for **Omarchy / Arch Linux**, **Debian / Ubuntu**, and universal Linux (`x86_64`).

## One-Line Install (Omarchy / Arch / Ubuntu / Any Linux)
```bash
curl -fsSL https://raw.githubusercontent.com/kinyewest/aceclient-linux/main/install.sh | bash
```

## Manual Downloads ([Releases](https://github.com/kinyewest/aceclient-linux/releases/tag/rv1))

### Omarchy / Arch Linux (`.pkg.tar.zst`)
```bash
curl -fLO https://github.com/kinyewest/aceclient-linux/releases/download/rv1/Ace-Client-rv1-x86_64.pkg.tar.zst
sudo pacman -U Ace-Client-rv1-x86_64.pkg.tar.zst
ace-client
```

### Debian / Ubuntu (`.deb`)
```bash
sudo apt install ./Ace-Client-rv1-Linux.deb
```

### Universal AppImage (works even without FUSE2!)
```bash
chmod +x Ace-Client-rv1-Linux.AppImage
APPIMAGE_EXTRACT_AND_RUN=1 WEBKIT_DISABLE_DMABUF_RENDERER=1 ./Ace-Client-rv1-Linux.AppImage
```

---
*Source code in this repository is AES-256-GCM encrypted. Official releases are compiled natively in isolated Arch Linux & Ubuntu CI containers with LTO and symbol stripping enabled.*
