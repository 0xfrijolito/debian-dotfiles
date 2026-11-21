# Debian Trixie · *El Cuaderno de Erdős*

> *«Un matemático es una máquina para convertir café en teoremas.»*  
> — Alfréd Rényi, en honor a Paul Erdős

Configuración completa de mi sistema **Debian GNU/Linux 13 (Trixie)** con **i3wm**, **Neovim**, **LaTeX** y una estética unificada en **Solarized8 Light**.

---

## La Filosofía: Lápiz, Papel y Mente

Paul Erdős recorrió el mundo entero con una maleta medio vacía. No poseía casi nada porque casi nada le hacía falta: un lápiz, unas hojas de papel, una mente despierta y la certeza de que en algún lugar existía *El Libro*, ese volumen imaginario donde se guardan las demostraciones más puras y elegantes de la matemática.

Este sistema operativo nace de esa misma intuición, traducida al oficio de hacer ciencia en el siglo XXI.

Hoy el lápiz es el teclado; el papel es el monitor; la biblioteca entera cabe en una terminal y en un visor de PDF. Sin embargo, el enemigo sigue siendo el mismo que en cualquier escritorio desordenado: **el ruido mental**. Ventanas que se superponen sin orden, notificaciones estridentes, entornos gráficos sobrecargados de efectos y menús que reclaman atención sin merecerla. Cada distracción innecesaria es una pequeña fractura en el hilo de un razonamiento.

Por eso este sistema obedece a tres principios sencillos:

1. **Minimalismo radical como higiene mental.**  
   Solo vive aquí lo indispensable para pensar, calcular, escribir, leer y demostrar. Un gestor de ventanas en mosaico (`i3`) que organiza el espacio como una hoja cuadriculada; una terminal veloz (`kitty`); un editor modal (`Neovim`) que responde a la velocidad del pensamiento; un compilador de LaTeX (`TeX Live` + `latexmk`) y un visor silencioso (`Zathura`). Nada sobra, nada estorba.

2. **La claridad del papel (*Solarized8 Light*).**  
   En una época obsesionada con los fondos negros y el neón, este entorno elige conscientemente la luz. La paleta **Solarized8 Light** —crema cálido de pergamino (`#fdf6e3`), lino suave (`#eee8d5`), tinta grafito (`#586e75` / `#657b83`) y azul de pluma fuente (`#268bd2`)— imita la serenidad de una página iluminada por luz natural. Los colores claros mantienen la vigilia, reducen el contraste agresivo y devuelven a la pantalla la honestidad de un cuaderno abierto sobre un escritorio limpio.

3. **El teclado como extensión de la mano.**  
   Desde cambiar de espacio de trabajo hasta redactar una demostración o recorrer un artículo en PDF, las mismas teclas (`h`, `j`, `k`, `l`) gobiernan todo el sistema. Cuando las manos no abandonan el teclado, la fricción desaparece y solo queda el diálogo directo entre la idea y la página.

---

## Estética y Paleta de Colores

Todo el ecosistema —desde la pantalla de inicio de sesión (`LightDM`) hasta el último píxel de `Zathura`, `Kitty`, `Rofi`, `Dunst`, `i3` y `Neovim`— comparte exactamente el mismo lenguaje visual:

| Rol | Color | Hex | Uso en el sistema |
| :--- | :---: | :--- | :--- |
| **Papel base** | Fondo principal | `#fdf6e3` | Terminal, editor, Rofi, Dunst, Zathura, Login |
| **Lino / Superficie** | Fondo secundario | `#eee8d5` | Barra `i3status`, pestañas inactivas, barras de estado |
| **Tinta principal** | Texto enfocado | `#586e75` | Títulos activos, texto principal, barras |
| **Tinta grafito** | Texto cuerpo | `#657b83` | Código, prosa, ventanas inactivas |
| **Margen sutil** | Separadores | `#93a1a1` | Bordes inactivos, separadores, placeholders |
| **Pluma azul** | Acento principal | `#268bd2` | Ventana enfocada, workspace activo, botones, enlaces |
| **Cian** | Indicador / hover | `#2aa198` | Indicador de split en i3, resaltado activo |
| **Verde oliva** | Estado óptimo | `#859900` | Indicadores saludables en `i3status` |
| **Ámbar** | Advertencia | `#b58900` | Alertas moderadas y avisos |
| **Carmesí** | Urgente / error | `#dc322f` | Notificaciones críticas, workspaces urgentes |

- **Tipografía:** `JetBrains Mono` (10 pt en interfaz y barras, 11 pt SemiBold en `Kitty`).
- **Tema GTK (3 y 4):** `Adwaita` claro (`gtk-application-prefer-dark-theme=0`).
- **Iconos:** `Papirus-Light`.
- **Fondo de pantalla:** [`assets/wallpapers/solarized-stripes.png`](assets/wallpapers/solarized-stripes.png) (11 KB, minimalista en tonos Solarized, aplicado con `feh` tanto en el escritorio como en el *greeter*).

---

## Anatomía del Sistema

### 1. Base del Sistema y Sesión
- **Distribución:** Debian GNU/Linux 13 (*Trixie*), kernel `linux-image-amd64`.
- **Servidor gráfico:** `Xorg` (`x11`), con `~/.xsessionrc` configurando el monitor `HDMI-1` a `1920x1080 @ 144Hz` vía `xrandr`.
- **Display Manager y Bloqueo:** `LightDM` con `lightdm-gtk-greeter` configurado por defecto para iniciar `i3`, vestido con un tema CSS propio (**`SolarizedLight-Greeter`**) que refleja la misma paleta crema y azul desde el instante en que se enciende la máquina. El bloqueo automático en suspensión y cierre de tapa corre con `light-locker`.
- **Audio, Red y Energía:** `PipeWire` + `WirePlumber` + `pavucontrol` + `playerctl`; `NetworkManager` (`nm-applet`), `BlueZ` (`blueman-applet`) y `brightnessctl`.

### 2. Window Manager y Escritorio Mínimo
- **i3wm** (`config/i3/config`):
  - Tecla modificadora `Mod4` (`Super`).
  - Bordes limpios de `2 px`, *gaps* internos de `6 px` con `smart_gaps on` y `smart_borders on` (cuando hay una sola ventana, ocupa el lienzo completo sin desperdiciar un píxel).
  - Navegación estilo Vim (`h/j/k/l`), 10 *workspaces* numerados y reglas flotantes para utilidades (`Pavucontrol`, `Arandr`, `Blueman-manager`, `Lxappearance`, `Nm-connection-editor`, `Lxpolkit`).
  - Capturas de pantalla con `maim` + `xclip` guardadas automáticamente en `~/Pictures/Screenshots/` y notificadas con `notify-send`.
- **i3status** (`config/i3status/config`): barra inferior austera con Wi-Fi, Ethernet, disco disponible, RAM, CPU, volumen, batería y reloj.
- **Picom** (`config/picom/picom.conf`): compositor mínimo con backend `xrender`, `vsync = true`, sombras desactivadas para conservar líneas nítidas y un desvanecimiento muy sutil.
- **Rofi** (`config/rofi/config.rasi`): lanzador de aplicaciones (`drun`), comandos (`run`) y selector de ventanas (`window`), sin barras de desplazamiento y con bordes redondeados en azul Solarized.
- **Dunst** (`config/dunst/dunstrc`): notificaciones discretas en la esquina superior derecha, diferenciadas por urgencia (*low*, *normal*, *critical*).

### 3. Terminal y Shell
- **Kitty** (`config/kitty/kitty.conf`): acelerada por GPU, `JetBrains Mono SemiBold 11pt`, sin campana sonora, 10 000 líneas de historial, barra de pestañas inferior estilo *powerline* inclinado y paleta completa Solarized8 Light.
- **Bash** (`home/.bashrc`, `home/.bash_aliases`, `home/.profile`):
  - Aplicaciones por defecto exportadas: `TERMINAL=kitty`, `EDITOR=nvim`, `VISUAL=nvim`, `BROWSER=brave-browser`.
  - Alias útiles: `vim='nvim'`, `cheat-i3` y `cheat-nvim` (renderizados en terminal con `glow`).

### 4. El Taller Científico
- **Neovim** (`config/nvim/`): configuración modular en Lua gestionada con `lazy.nvim`, diseñada como un cuaderno de investigación:
  - **Interfaz:** `vim-solarized8` (light), `lualine.nvim` sin iconos superfluos, `which-key.nvim`, `oil.nvim` (explorar directorios como si fueran buffers de texto) y `mini.pick` (búsqueda rápida de archivos, grep y buffers).
  - **Escritura matemática en LaTeX:** `VimTeX` (`v2.18`) con compilación continua mediante `latexmk`, **SyncTeX** bidireccional hacia `Zathura`, *conceal* de símbolos matemáticos y griegos (`conceallevel=2`), corrector ortográfico automático en `.tex` e indentación de 2 espacios.
  - **Plantillas académicas integradas (`templates.lua`):**
    - `:NewMathPaper` (`<leader>tm`): genera un proyecto listo para artículo de Matemáticas (estilo **SMF**).
    - `:NewAstroPaper` (`<leader>ta`): genera un proyecto listo para reporte técnico de Astronomía (estilo **arXiv**).
  - **Autocompletado y Snippets:** `nvim-cmp` + `LuaSnip` con *snippets* propios para LaTeX (`beg`, `eq`, `ali`, `thm`, `prf`, `sec`, `ssec`, `frac`, `fig`) y Python (`main`, `def`, `cls`), además de `nvim-treesitter` (`python`, `bibtex`, `lua`, `markdown`) y `nvim-autopairs`.
  - **Ejecución rápida de Python:** `<leader>r` guarda y ejecuta el script actual en una terminal dividida en la parte inferior.
- **TeX Live y Zathura**:
  - Suite científica completa (`texlive-science`, `texlive-latex-extra`, `texlive-xetex`, `texlive-luatex`, `biber`, `latexmk` configurado en `home/.latexmkrc`).
  - **Zathura** (`config/zathura/zathurarc`): visor de PDF ligero controlado por teclado, con integración SyncTeX y un modo *recolor* (`i`) que tiñe cualquier PDF blanco puro con el tono crema `#fdf6e3` y tinta `#586e75` de Solarized Light.
- **Cómputo Científico y Desarrollo**:
  - **Python 3.13** con `IPython`, `Jupyter`, `Euporie` (notebooks de Jupyter interactivos directamente dentro de `kitty`), `Jupytext`, `NumPy` y `Matplotlib`.
  - **Go**, **Node.js/npm**, **LibreOffice**, **PCManFM**, **Brave Browser**, **Glow** y **Mullvad VPN**.

---

## Estructura del Repositorio

```text
debian-dotfiles/
├── README.md                  # Este manifiesto y guía del sistema
├── install.sh                 # Script de instalación con respaldo automático
├── packages/
│   ├── apt-core.txt           # Paquetes esenciales de usuario (curados por categoría)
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

Para las herramientas científicas de Python (recomendado en entorno virtual o con `pipx`/`pip --user`):

```bash
pip3 install --user -r packages/python-scientific.txt
```

### 2. Desplegar los dotfiles

El script `install.sh` crea automáticamente una copia de seguridad en `~/.dotfiles-backup-YYYYMMDD_HHMMSS` antes de sobrescribir archivos existentes:

```bash
chmod +x install.sh
./install.sh
```

Si también deseas instalar la configuración y el tema Solarized Light de **LightDM** en `/etc/lightdm` y `/usr/share/themes`:

```bash
./install.sh --with-lightdm
```

### 3. Primer arranque de Neovim

Abre `nvim`; `lazy.nvim` descargará e instalará automáticamente todos los plugins fijados en `config/nvim/lazy-lock.json`.

---

## Atajos Esenciales

Las referencias completas viven en [`cheatsheets/i3.md`](cheatsheets/i3.md) y [`cheatsheets/nvim.md`](cheatsheets/nvim.md) (accesibles desde la terminal con `cheat-i3` y `cheat-nvim`).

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
