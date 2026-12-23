# My NixOS configuration
<br>
<div align="center">
    <a href="https://github.com/simon-bueler/nixos/">
        <img src="https://img.shields.io/github/repo-size/simon-bueler/nixos?color={primarycolor}&labelColor={backgroundcolor}&style=for-the-badge&logo=github&logoColor={primarycolor}">
    </a>
    <a href="https://nixos.org">
        <img src="https://img.shields.io/badge/NixOS-unstable-blue.svg?style=for-the-badge&labelColor={backgroundcolor}&logo=NixOS&logoColor={primarycolor}&color={primarycolor}">
    </a>
    <a href="https://github.com/simon-bueler/nixos/blob/main/LICENSE">
        <img src="https://img.shields.io/static/v1.svg?style=for-the-badge&label=License&message=MIT&colorA={backgroundcolor}&colorB={primarycolor}&logo=unlicense&logoColor={primarycolor}"/>
    </a>
</div>
<br>

> [!WARNING]
> This is my personal configuration. They may change without notice and can be in a broken state. Use at own risk.

# 📓 Components
|                             | NixOS / Manjaro + Niri                                                               |
| --------------------------- | :------------------------------------------------------------------------------------:
| **Window Manager**          | [Niri][niri] |
| **Bar**                     | [Noctalia-Shell][noctalia] |
| **Application Launcher**    | [Noctalia-Shell][noctalia] |
| **Terminal Emulator**       | [Kitty][kitty] |
| **Shell**                   | [zsh][zsh] |

# 🚀 Usage / Apply Configuration

## NixOS (`nixSer4`)
```bash
sudo nixos-rebuild switch --flake .#nixSer4
```

## Manjaro / Non-NixOS Linux (`manjaro-pc`, Standalone Home Manager)
Apply changes:
```bash
home-manager switch --flake .#manjaro-pc -b backup
```

First-time bootstrap (if `home-manager` / flakes are not yet active):
```bash
NIX_CONFIG="experimental-features = nix-command flakes" \
  nix run home-manager/master -- switch --flake .#manjaro-pc -b backup
```

One-time Manjaro host setup (install Niri + Noctalia alongside GNOME and enable GPU driver integration for Nix GUI apps):
```bash
sudo pacman -S --needed niri noctalia xwayland-satellite
sudo "$(readlink -f ~/.nix-profile/bin/non-nixos-gpu-setup)"
```

## macOS (`MbAir`, nix-darwin)
Apply changes:
```bash
sudo darwin-rebuild switch --flake .#MbAir
```

First-time bootstrap (if `darwin-rebuild` is not yet installed):
```bash
sudo nix --extra-experimental-features "nix-command flakes" \
  run nix-darwin/master#darwin-rebuild -- switch --flake .#MbAir
```

# 👥 People

These are the people whom I've taken inspiration or code from while writing these
configs. There surely are more but I tend to forget. Regardless, I am thankful
to all of them.

[vimjoyer](https://github.com/vimjoyer/nixconf) - [anotherhadi](https://github.com/anotherhadi) - [Sascha Koenig](https://www.youtube.com/@m3tam3re) - [fufexan](https://github.com/fufexan) - [elliottminns](https://github.com/elliottminns)
