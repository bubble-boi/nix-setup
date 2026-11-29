# Note

## Shortcuts
| Key | Action |
|---|---|
| `Win + Enter` | Temporary Terminal |
| `Win + Shift + Enter` | Work Terminal  |
| `Win + R` | Launcher |
| `Win + V` | Clipboard |
| `Win + L` | Lock |
| `Win + M` | Logout |
| `Win + Shift + A` | Full screenshot |
| `Win + Shift + S` | Area screenshot |
| `Win + Shift + D` | Color picker |
| `Caps Lock` | Toggle IME |
| `Fn + F5 / F6` | Brightness - / + |
| `Fn + F2 / F3` | Volume - / + |

## Install

```bash
mkdir -p /mnt/etc
git clone https://github.com/bubble-boi/nix-setup.git /mnt/etc/nixos
nixos-generate-config --root /mnt

nix-channel --add https://channels.nixos.org/nixos-26.05 nixos
nix-channel --update
nixos-install
nixos-enter --root /mnt -c 'passwd qwe'
```

## Relocate

```bash
mkdir -p /mnt/home/qwe
mv /mnt/etc/nixos /mnt/home/qwe/nix-setup
nixos-enter --root /mnt -c 'chown -R qwe:users /home/qwe'
ln -s /home/qwe/nix-setup /mnt/etc/nixos

reboot
```
