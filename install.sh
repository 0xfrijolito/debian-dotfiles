#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d_%H%M%S)"

echo "==> Instalando configuracion Debian + i3 (Solarized8 Light)"
echo "    Repositorio: $REPO_DIR"
echo "    Respaldo:    $BACKUP_DIR"

backup_and_copy() {
    local src="$1"
    local dst="$2"
    mkdir -p "$(dirname "$dst")"
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        mkdir -p "$BACKUP_DIR/$(dirname "${dst#$HOME/}")"
        cp -a "$dst" "$BACKUP_DIR/${dst#$HOME/}"
    fi
    cp -a "$src" "$dst"
}

echo "==> Copiando dotfiles en $HOME ..."
for f in .bashrc .bash_aliases .profile .latexmkrc .xsessionrc .fehbg; do
    if [ -f "$REPO_DIR/home/$f" ]; then
        backup_and_copy "$REPO_DIR/home/$f" "$HOME/$f"
    fi
done

echo "==> Copiando configuraciones en $HOME/.config ..."
for item in i3 i3status kitty rofi dunst picom zathura glow gtk-3.0 gtk-4.0 pcmanfm libfm nvim; do
    if [ -d "$REPO_DIR/config/$item" ]; then
        mkdir -p "$HOME/.config/$item"
        cp -a "$REPO_DIR/config/$item/." "$HOME/.config/$item/"
    fi
done
backup_and_copy "$REPO_DIR/config/mimeapps.list" "$HOME/.config/mimeapps.list"

echo "==> Copiando fondo de pantalla y cheatsheets ..."
mkdir -p "$HOME/Pictures" "$HOME/Documents/cheatsheets"
cp -a "$REPO_DIR/assets/wallpapers/solarized-stripes.png" "$HOME/Pictures/o9dyd7139bga1.png"
cp -a "$REPO_DIR/cheatsheets/." "$HOME/Documents/cheatsheets/"

echo "==> Copiando respaldo local del tema de LightDM ..."
mkdir -p "$HOME/.local/share/solarized-greeter"
cp -a "$REPO_DIR/system/lightdm/50-theme.conf" "$HOME/.local/share/solarized-greeter/50-theme.conf"
cp -a "$REPO_DIR/system/lightdm/SolarizedLight-Greeter/gtk-3.0/gtk.css" "$HOME/.local/share/solarized-greeter/gtk.css"

if [[ "${1:-}" == "--with-lightdm" ]]; then
    echo "==> Aplicando configuracion de LightDM (requiere sudo) ..."
    sudo mkdir -p /etc/lightdm/lightdm.conf.d /etc/lightdm/lightdm-gtk-greeter.conf.d
    sudo mkdir -p /usr/share/themes/SolarizedLight-Greeter/gtk-3.0 /usr/share/backgrounds
    sudo cp "$REPO_DIR/system/lightdm/50-i3-default.conf" /etc/lightdm/lightdm.conf.d/50-i3-default.conf
    sudo cp "$REPO_DIR/system/lightdm/50-theme.conf" /etc/lightdm/lightdm-gtk-greeter.conf.d/50-theme.conf
    sudo cp "$REPO_DIR/system/lightdm/SolarizedLight-Greeter/gtk-3.0/gtk.css" /usr/share/themes/SolarizedLight-Greeter/gtk-3.0/gtk.css
    sudo cp "$REPO_DIR/assets/wallpapers/solarized-stripes.png" /usr/share/backgrounds/solarized-stripes.png
else
    echo "    (Opcional) Ejecuta './install.sh --with-lightdm' para instalar el tema de LightDM en /etc y /usr/share."
fi

echo "==> Listo. Abre 'nvim' para que lazy.nvim instale los plugins y recarga i3 con Mod+Shift+r."
