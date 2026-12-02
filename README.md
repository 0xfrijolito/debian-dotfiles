# Debian Trixie · *El Cuaderno de Erdős*

> *«Un matemático es una máquina para convertir café en teoremas.»*  
> — Alfréd Rényi, en honor a Paul Erdős

Configuración completa de mi sistema **Debian GNU/Linux 13 (Trixie)** con **i3wm**, **Neovim**, **LaTeX** y paleta **Solarized8 Light**.

![debian-dotfiles configuracion -- nvim con latex + visor + navegador con musica ](./docs/images/2026-12-02_12-24-54.png)

---

## Filosofía

Paul Erdős vivió casi toda su vida viajando de universidad en universidad con una sola maleta. No acumulaba cosas porque para hacer matemáticas solo necesitaba lápiz, papel y su mente.

Este sistema intenta llevar esa misma idea a cómo se hace ciencia hoy: **reducir el entorno a lo mínimo indispensable para pensar, calcular, escribir y leer sin ruido mental**. Sin entornos de escritorio pesados, sin animaciones que estorben ni notificaciones innecesarias. Todo se controla desde el teclado con la misma lógica (`h/j/k/l` en el gestor de ventanas, en el editor y en el visor de PDF), dejando el mayor espacio posible a las ideas y el menor posible a la herramienta.

Para la apariencia se eligió **Solarized8 Light** (junto con `JetBrains Mono`, `Adwaita` claro e iconos `Papirus-Light`), tanto en el escritorio como en la pantalla de inicio de sesión (`LightDM`). Es una paleta clara, tranquila y de bajo contraste agresivo que ayuda a no perder el foco durante sesiones largas; además, se limita deliberadamente a 16 colores bien pensados. Como decía Terry A. Davis al defender las paletas reducidas: *«pintar con 16 millones de colores es muy complicado; con 16, en cambio, todo se vuelve sencillo»*.

---

## Anatomía del Sistema

### 1. Base del Sistema y Sesión
- **Distribución:** Debian GNU/Linux 13 (*Trixie*), kernel `linux-image-amd64`.
- **Servidor gráfico:** `Xorg` (`x11`), con `~/.xsessionrc` configurable de forma interactiva (por ejemplo `HDMI-1` a `1920x1080 @ 144Hz` vía `xrandr`).
- **GPU y cómputo acelerado (opcional):** Drivers privativos de **NVIDIA** (`nvidia-driver`, incluye `libcuda1` para LLMs locales, PyTorch, Ollama, etc.) listados en `packages/apt-nvidia.txt` (probado con **RTX 4060**). `nvidia-cuda-toolkit` queda como opcional solo para compilar código CUDA con `nvcc`.
- **Almacenamiento secundario (opcional):** Soporte en `install.sh` para montar discos secundarios/externos en `/mnt/HDD1TB` vía `/etc/fstab` por `UUID` con `nofail,x-gvfs-show` (visible en la barra lateral de PCManFM como unidad independiente) y mostrar su espacio libre en `i3status`.
- **Inicio de sesión y bloqueo:** `LightDM` + `lightdm-gtk-greeter` con sesión por defecto en `i3` y tema CSS propio (`SolarizedLight-Greeter`). Bloqueo automático en suspensión y cierre de tapa mediante `light-locker`.
- **Audio, Red y Energía:** `PipeWire` + `WirePlumber` + `pavucontrol` + `playerctl`; `NetworkManager` (`nm-applet`), `BlueZ` (`blueman-applet`) y `brightnessctl`.

### 2. Window Manager y Escritorio Mínimo
- **i3wm** (`config/i3/config`):
  - Tecla modificadora `Mod4` (`Super`), bordes de `2 px`, *gaps* internos de `6 px` con `smart_gaps on` y `smart_borders on`.
  - Navegación estilo Vim (`h/j/k/l`), 10 *workspaces* y reglas flotantes para utilidades (`Pavucontrol`, `Arandr`, `Blueman-manager`, `Lxappearance`, `Nm-connection-editor`, `Lxpolkit`).
  - Capturas de pantalla con `maim` + `xclip` guardadas en `~/Pictures/Screenshots/` y notificadas con `notify-send`.
  - Fondo de pantalla minimalista aplicado con `feh` (`assets/wallpapers/solarized-stripes.png`).
- **i3status** (`config/i3status/config`): barra inferior sobria con Wi-Fi, Ethernet, disco disponible, RAM, CPU, volumen, batería y reloj.
- **Picom** (`config/picom/picom.conf`): backend `xrender`, `vsync = true`, sin sombras y con transiciones muy sutiles.
- **Rofi** (`config/rofi/config.rasi`): lanzador de aplicaciones (`drun`), comandos (`run`) y selector de ventanas (`window`).
- **Dunst** (`config/dunst/dunstrc`): notificaciones ligeras en la esquina superior derecha.

### 3. Terminal y Shell
- **Kitty** (`config/kitty/kitty.conf`): `JetBrains Mono SemiBold 11pt`, sin campana de audio, 10 000 líneas de historial, barra de pestañas inferior y esquema Solarized8 Light.
- **Bash** (`home/.bashrc`, `home/.bash_aliases`, `home/.profile`):
  - Variables por defecto: `TERMINAL=kitty`, `EDITOR=nvim`, `VISUAL=nvim`, `BROWSER=brave-browser`.
  - Alias útiles: `vim='nvim'`, `cheat-i3` y `cheat-nvim` (renderizados en terminal con `glow`).

### 4. El Taller Científico
- **Neovim** (`config/nvim/`): configuración modular en Lua con `lazy.nvim`:
  - **Interfaz y navegación:** `vim-solarized8` (light), `lualine.nvim` sin iconos, `which-key.nvim`, `oil.nvim` (explorador de archivos como buffer) y `mini.pick` (archivos, grep y buffers).
  - **LaTeX:** `VimTeX` (`v2.18`) con compilación continua mediante `latexmk`, **SyncTeX** bidireccional con `Zathura`, *conceal* de símbolos matemáticos (`conceallevel=2`), corrector ortográfico automático en `.tex` e indentación de 2 espacios.
  - **Plantillas académicas (`templates.lua`):**
    - `:NewMathPaper` (`<leader>tm`): proyecto LaTeX para artículo de Matemáticas (estilo **SMF**).
    - `:NewAstroPaper` (`<leader>ta`): proyecto LaTeX para reporte técnico de Astronomía (estilo **arXiv**).
  - **Completado y Snippets:** `nvim-cmp` + `LuaSnip` con *snippets* propios para LaTeX (`beg`, `eq`, `ali`, `thm`, `prf`, `sec`, `ssec`, `frac`, `fig`) y Python (`main`, `def`, `cls`), junto con `nvim-treesitter` (`python`, `bibtex`, `lua`, `markdown`) y `nvim-autopairs`.
  - **Python:** `<leader>r` guarda y ejecuta el script actual en una terminal dividida en la parte inferior.
- **TeX Live y Zathura**:
  - Suite completa (`texlive-science`, `texlive-latex-extra`, `texlive-xetex`, `texlive-luatex`, `biber`, `latexmk` configurado en `home/.latexmkrc`).
  - **Zathura** (`config/zathura/zathurarc`): visor PDF controlado por teclado, con SyncTeX y modo *recolor* (`i`) para leer cualquier PDF con el fondo crema `#fdf6e3` y texto `#586e75`.
- **Cómputo Científico y Utilidades**:
  - **Python 3.13** con `IPython`, `Jupyter`, `Euporie` (notebooks de Jupyter en la terminal), `Jupytext`, `NumPy` y `Matplotlib`.
  - **Go**, **Node.js/npm**, **LibreOffice**, **PCManFM**, **Brave Browser**, **Glow** y **Mullvad VPN**.

---

## Estructura del Repositorio

```text
debian-dotfiles/
├── README.md                  # Filosofía y documentación del sistema
├── install.sh                 # Instalador interactivo (pantalla, disco, NVIDIA/CUDA, LightDM)
├── packages/
│   ├── apt-core.txt           # Paquetes esenciales de usuario (por categoría)
│   ├── apt-nvidia.txt         # Drivers privativos de NVIDIA y CUDA Toolkit
│   ├── apt-manual-full.txt    # Fotografía completa de `apt-mark showmanual`
│   └── python-scientific.txt  # Herramientas científicas de Python
├── home/                      # Dotfiles de $HOME (.bashrc, .bash_aliases, .profile, .latexmkrc, .xsessionrc, .fehbg)
├── config/                    # Configuraciones de ~/.config (i3, i3status, kitty, rofi, dunst, picom, zathura, nvim, gtk-3.0/4.0, glow, pcmanfm, libfm, mimeapps.list)
├── system/
│   └── lightdm/               # Configuración de LightDM y tema CSS SolarizedLight-Greeter
├── assets/
│   └── wallpapers/            # Fondo de pantalla minimalista Solarized
└── cheatsheets/               # Guías rápidas de referencia (i3.md y nvim.md)
```

---

## Instalación y Restauración

### 1. Instalar paquetes en una instalación limpia de Debian 13 (Trixie)

```bash
sudo apt update
grep -vE '^\s*(#|$)' packages/apt-core.txt | xargs sudo apt install -y
```

Para las herramientas científicas de Python (recomendado en entorno virtual o con `pip --user`):

```bash
pip3 install --user -r packages/python-scientific.txt
```

### 2. Desplegar los dotfiles (instalador interactivo)

`install.sh` guarda una copia de seguridad en `~/.dotfiles-backup-YYYYMMDD_HHMMSS` antes de sobrescribir archivos existentes y realiza **preguntas intermedias** para adaptar la configuración al hardware del equipo:

- **Monitor y tasa de refresco:** permite configurar salida, resolución y Hz (ej. `1920x1080 @ 144Hz`) o dejar modo estándar.
- **Tipo de equipo:** desactiva el indicador de batería en `i3status` si es una PC de escritorio.
- **Disco secundario / externo:** permite añadir un disco ya formateado a `/etc/fstab` (por `UUID` con `nofail,x-gvfs-show`, montado en `/mnt/HDD1TB` por defecto) y mostrarlo en `i3status`.
- **Paquetes esenciales:** instalación opcional de `packages/apt-core.txt`.
- **GPU NVIDIA y CUDA:** habilita `contrib non-free`, instala `packages/apt-nvidia.txt` + headers del kernel y avisa si Secure Boot está activo (MOK).
- **Tema de LightDM:** instalación opcional en `/etc/lightdm` y `/usr/share/themes`.

```bash
chmod +x install.sh
./install.sh
```

También admite ejecución sin preguntas (`./install.sh --non-interactive`) o forzar la instalación de LightDM (`./install.sh --with-lightdm`).

### 3. Primer arranque de Neovim

Abre `nvim`; `lazy.nvim` instalará automáticamente todos los plugins fijados en `config/nvim/lazy-lock.json`.

---

## Atajos Esenciales

Las referencias completas están en [`cheatsheets/i3.md`](cheatsheets/i3.md) y [`cheatsheets/nvim.md`](cheatsheets/nvim.md) (también accesibles desde la terminal con `cheat-i3` y `cheat-nvim`).

| Contexto | Atajo | Acción |
| :--- | :--- | :--- |
| **i3** | `Super + Enter` | Abrir terminal (`kitty`) |
| **i3** | `Super + d` / `Super + Shift + d` | Lanzador `rofi` (apps / ventanas) |
| **i3** | `Super + h/j/k/l` | Mover foco entre ventanas |
| **i3** | `Super + Shift + s` | Captura de región al portapapeles y a disco |
| **i3** | `Super + Ctrl + l` | Bloquear pantalla (`light-locker`) |
| **Neovim** | `<Space>tm` / `<Space>ta` | Nuevo paper de Matemáticas (SMF) / Astronomía (arXiv) |
| **Neovim** | `\ll` / `\lv` | Compilar LaTeX continuamente / abrir en Zathura |
| **Neovim** | `<Space>r` | Ejecutar script de Python actual |
| **Neovim** | `-` / `<Space>ff` / `<Space>fg` | Explorador `oil.nvim` / buscar archivos / grep |
| **Zathura** | `i` | Alternar tinte *Solarized Light* en páginas PDF |
