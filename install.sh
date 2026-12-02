#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d_%H%M%S)"

WITH_LIGHTDM=false
NON_INTERACTIVE=false
NEEDS_REBOOT=false

for arg in "$@"; do
    case "$arg" in
        --with-lightdm)
            WITH_LIGHTDM=true
            ;;
        --non-interactive|--defaults)
            NON_INTERACTIVE=true
            ;;
        -h|--help)
            cat <<'EOF'
Uso: ./install.sh [opciones]

Opciones:
  --with-lightdm     Instala también la configuración y el tema de LightDM en /etc y /usr/share.
  --non-interactive  Ejecuta sin preguntas interactivas usando valores conservadores por defecto.
  -h, --help         Muestra esta ayuda.
EOF
            exit 0
            ;;
        *)
            echo "Opción desconocida: $arg (usa --help para ver las opciones)" >&2
            exit 1
            ;;
    esac
done

ask_yes_no() {
    local prompt="$1"
    local default="${2:-N}"
    local hint="[s/N]"
    if [[ "$default" =~ ^[SsYy]$ ]]; then
        hint="[S/n]"
    fi

    if $NON_INTERACTIVE; then
        [[ "$default" =~ ^[SsYy]$ ]]
        return
    fi

    local reply
    while true; do
        read -r -p "$prompt $hint: " reply || reply=""
        reply="${reply:-$default}"
        case "$reply" in
            [SsYy]|[Ss][Ii]|[Yy][Ee][Ss]) return 0 ;;
            [Nn]|[Nn][Oo]) return 1 ;;
            *) echo "    Por favor responde 's' (sí) o 'n' (no)." ;;
        esac
    done
}

ask_value() {
    local prompt="$1"
    local default="$2"
    if $NON_INTERACTIVE; then
        printf '%s\n' "$default"
        return
    fi
    local reply
    read -r -p "$prompt [$default]: " reply || reply=""
    printf '%s\n' "${reply:-$default}"
}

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

echo "=================================================================="
echo "  Instalador Debian Trixie + i3 (Solarized8 Light)"
echo "  Repositorio: $REPO_DIR"
echo "  Respaldo:    $BACKUP_DIR"
echo "=================================================================="
echo

# ------------------------------------------------------------------
# 1. Dotfiles base y configuraciones de usuario
# ------------------------------------------------------------------
echo "==> [1/7] Copiando dotfiles base en $HOME ..."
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

echo "==> Copiando fondo de pantalla, cheatsheets y respaldo local de LightDM ..."
mkdir -p "$HOME/Pictures" "$HOME/Documents/cheatsheets" "$HOME/.local/share/solarized-greeter"
cp -a "$REPO_DIR/assets/wallpapers/solarized-stripes.png" "$HOME/Pictures/o9dyd7139bga1.png"
cp -a "$REPO_DIR/cheatsheets/." "$HOME/Documents/cheatsheets/"
cp -a "$REPO_DIR/system/lightdm/50-theme.conf" "$HOME/.local/share/solarized-greeter/50-theme.conf"
cp -a "$REPO_DIR/system/lightdm/SolarizedLight-Greeter/gtk-3.0/gtk.css" "$HOME/.local/share/solarized-greeter/gtk.css"
echo

# ------------------------------------------------------------------
# 2. Monitor y tasa de refresco (ej. 144Hz)
# ------------------------------------------------------------------
echo "==> [2/7] Configuración de pantalla (xrandr / ~/.xsessionrc)"
if ask_yes_no "¿Este equipo tiene un monitor de alta tasa de refresco (ej. 144Hz) o deseas configurar una salida específica con xrandr?" "N"; then
    if command -v xrandr >/dev/null 2>&1 && [ -n "${DISPLAY:-}" ]; then
        echo "    Salidas conectadas detectadas:"
        xrandr --query | awk '/ connected/{print "      - " $1 " " $3}' || true
    fi
    MON_OUT="$(ask_value "    Nombre de la salida (ej. HDMI-1, DP-1, eDP-1)" "HDMI-1")"
    MON_RES="$(ask_value "    Resolución deseada" "1920x1080")"
    MON_RATE="$(ask_value "    Tasa de refresco en Hz (ej. 144.01, 144, 120, 60)" "144.01")"
    cat > "$HOME/.xsessionrc" <<EOF
# Configurado por debian-dotfiles/install.sh
if command -v xrandr >/dev/null 2>&1; then
    xrandr --output ${MON_OUT} --mode ${MON_RES} --rate ${MON_RATE}
fi
EOF
    echo "    ~/.xsessionrc configurado para ${MON_OUT} @ ${MON_RES} (${MON_RATE}Hz)."
else
    cat > "$HOME/.xsessionrc" <<'EOF'
# Sin tasa de refresco fija (usa el modo por defecto del monitor).
# Para personalizarlo manualmente, descomenta y ajusta:
# if command -v xrandr >/dev/null 2>&1; then
#     xrandr --output HDMI-1 --mode 1920x1080 --rate 144.01
# fi
EOF
    echo "    Se dejó ~/.xsessionrc en modo estándar (sin forzar 144Hz)."
fi
echo

# ------------------------------------------------------------------
# 3. Tipo de equipo (Escritorio vs Portátil)
# ------------------------------------------------------------------
echo "==> [3/7] Tipo de equipo (Escritorio / Portátil)"
if ask_yes_no "¿Este equipo es una PC de escritorio (sin batería)?" "N"; then
    if [ -f "$HOME/.config/i3status/config" ]; then
        sed -i 's/^order += "battery all"/# order += "battery all"/' "$HOME/.config/i3status/config"
    fi
    echo "    Módulo de batería desactivado en ~/.config/i3status/config."
else
    echo "    Módulo de batería mantenido activo en ~/.config/i3status/config."
fi
echo

# ------------------------------------------------------------------
# 4. Disco secundario / externo (HDD/SSD adicional)
# ------------------------------------------------------------------
echo "==> [4/7] Disco secundario o externo"
if ask_yes_no "¿Este equipo tiene un disco secundario o externo (ej. HDD de 1TB) para montar y mostrar en i3status?" "N"; then
    echo "    Discos y particiones detectados actualmente:"
    lsblk -o NAME,SIZE,TYPE,FSTYPE,LABEL,MOUNTPOINT,MODEL || true
    echo
    DISK_MOUNT="$(ask_value "    Punto de montaje deseado" "/mnt/HDD1TB")"
    DISK_LABEL="$(ask_value "    Etiqueta corta para la barra i3status" "HDD1TB")"

    if ask_yes_no "    ¿Deseas configurar el montaje automático en /etc/fstab ahora (requiere sudo)?" "N"; then
        DISK_DEV="$(ask_value "    Ruta de la partición ya formateada (ej. /dev/sda1; dejar vacío para omitir)" "")"
        if [ -n "$DISK_DEV" ]; then
            if [ ! -b "$DISK_DEV" ]; then
                echo "    [AVISO] $DISK_DEV no existe como dispositivo de bloque. Se omite /etc/fstab."
            else
                DISK_UUID="$(sudo blkid -s UUID -o value "$DISK_DEV" || true)"
                DISK_FSTYPE="$(sudo blkid -s TYPE -o value "$DISK_DEV" || true)"
                if [ -z "$DISK_UUID" ] || [ -z "$DISK_FSTYPE" ]; then
                    echo "    [AVISO] $DISK_DEV no tiene sistema de archivos (UUID/FSTYPE vacío)."
                    echo "            Por seguridad este script no formatea discos automáticamente."
                    echo "            Crea primero la partición y formatea (ej. mkfs.ext4 $DISK_DEV) y vuelve a intentarlo."
                else
                    sudo mkdir -p "$DISK_MOUNT"
                    if ! grep -q "$DISK_UUID" /etc/fstab; then
                        echo "UUID=$DISK_UUID $DISK_MOUNT $DISK_FSTYPE defaults,nofail,x-gvfs-show 0 2" | sudo tee -a /etc/fstab >/dev/null
                        echo "    Entrada añadida a /etc/fstab (con nofail y x-gvfs-show)."
                    else
                        echo "    El UUID $DISK_UUID ya existe en /etc/fstab."
                    fi
                    sudo systemctl daemon-reload
                    sudo mount -a
                    sudo chown "$USER:$USER" "$DISK_MOUNT" || true
                    echo "    Disco montado en $DISK_MOUNT."
                fi
            fi
        fi
    fi

    if [ -f "$HOME/.config/i3status/config" ] && ! grep -q "disk \"$DISK_MOUNT\"" "$HOME/.config/i3status/config"; then
        sed -i "s|^order += \"disk /\"|order += \"disk /\"\norder += \"disk ${DISK_MOUNT}\"|" "$HOME/.config/i3status/config"
        cat >> "$HOME/.config/i3status/config" <<EOF

disk "${DISK_MOUNT}" {
    format = "${DISK_LABEL}: %avail"
}
EOF
        echo "    Indicador de espacio añadido a ~/.config/i3status/config."
    fi
else
    echo "    Sin disco secundario adicional configurado."
fi
echo

# ------------------------------------------------------------------
# 5. Paquetes esenciales de Debian
# ------------------------------------------------------------------
echo "==> [5/7] Paquetes esenciales (packages/apt-core.txt)"
if ask_yes_no "¿Deseas instalar los paquetes esenciales de Debian desde packages/apt-core.txt (requiere sudo)?" "N"; then
    sudo apt-get update
    grep -vE '^\s*(#|$)' "$REPO_DIR/packages/apt-core.txt" | xargs sudo apt-get install -y
else
    echo "    Omitido. Puedes instalarlos luego con:"
    echo "      grep -vE '^\\s*(#|$)' packages/apt-core.txt | xargs sudo apt install -y"
fi
echo

# ------------------------------------------------------------------
# 6. GPU NVIDIA y CUDA
# ------------------------------------------------------------------
echo "==> [6/7] GPU NVIDIA y soporte CUDA"
if ask_yes_no "¿Este equipo tiene una GPU NVIDIA (ej. RTX 4060) y deseas instalar drivers privativos (requiere sudo)?" "N"; then
    if ! grep -qE '^deb .* non-free( |$)' /etc/apt/sources.list; then
        if ask_yes_no "    ¿Habilitar repositorios 'contrib' y 'non-free' en /etc/apt/sources.list?" "S"; then
            sudo cp /etc/apt/sources.list /etc/apt/sources.list.bak
            sudo sed -i -E 's/^(deb(-src)? .* trixie(-security|-updates)? main) non-free-firmware$/\1 contrib non-free non-free-firmware/' /etc/apt/sources.list
            echo "    Componentes contrib y non-free habilitados (respaldo en /etc/apt/sources.list.bak)."
        fi
    fi
    sudo apt-get update
    sudo apt-get install -y "linux-headers-$(uname -r)" $(grep -vE '^\s*(#|$)' "$REPO_DIR/packages/apt-nvidia.txt")
    if ask_yes_no "    ¿Instalar también nvidia-cuda-toolkit (nvcc/headers para compilar CUDA, ~2 GB; NO necesario para Ollama/PyTorch)?" "N"; then
        sudo apt-get install -y nvidia-cuda-toolkit
    fi
    NEEDS_REBOOT=true

    if command -v mokutil >/dev/null 2>&1 && mokutil --sb-state 2>/dev/null | grep -qi "SecureBoot enabled"; then
        echo
        echo "    [IMPORTANTE] Secure Boot está ACTIVO en este equipo."
        echo "    Para que el módulo de kernel de NVIDIA cargue tras reiniciar, debes"
        echo "    enrolar la clave MOK de DKMS (/var/lib/dkms/mok.pub) con:"
        echo "      sudo mokutil --import /var/lib/dkms/mok.pub"
        echo "    y aceptar 'Enroll MOK' en la pantalla azul al reiniciar."
    fi
else
    echo "    Instalación de drivers NVIDIA/CUDA omitida."
fi
echo

# ------------------------------------------------------------------
# 7. Tema y configuración de LightDM
# ------------------------------------------------------------------
echo "==> [7/7] Configuración de LightDM"
if $WITH_LIGHTDM || ask_yes_no "¿Deseas aplicar la configuración y el tema SolarizedLight de LightDM en /etc y /usr/share (requiere sudo)?" "N"; then
    sudo mkdir -p /etc/lightdm/lightdm.conf.d /etc/lightdm/lightdm-gtk-greeter.conf.d
    sudo mkdir -p /usr/share/themes/SolarizedLight-Greeter/gtk-3.0 /usr/share/backgrounds
    sudo cp "$REPO_DIR/system/lightdm/50-i3-default.conf" /etc/lightdm/lightdm.conf.d/50-i3-default.conf
    sudo cp "$REPO_DIR/system/lightdm/50-theme.conf" /etc/lightdm/lightdm-gtk-greeter.conf.d/50-theme.conf
    sudo cp "$REPO_DIR/system/lightdm/SolarizedLight-Greeter/gtk-3.0/gtk.css" /usr/share/themes/SolarizedLight-Greeter/gtk-3.0/gtk.css
    sudo cp "$REPO_DIR/assets/wallpapers/solarized-stripes.png" /usr/share/backgrounds/solarized-stripes.png
    echo "    Tema de LightDM instalado correctamente."
else
    echo "    Omitido. Puedes aplicarlo luego con './install.sh --with-lightdm'."
fi

echo
echo "=================================================================="
echo "  ==> Instalación finalizada."
echo "      - Abre 'nvim' para que lazy.nvim instale los plugins."
echo "      - Recarga i3 con Mod+Shift+r."
if $NEEDS_REBOOT; then
    echo "      - REINICIA el sistema para cargar el driver de NVIDIA y CUDA."
fi
echo "=================================================================="
