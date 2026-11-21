# Neovim Cheatsheet

> **Líder principal (`<leader>`):** `<Space>`  
> **Líder local LaTeX (`<localleader>`):** `\`  
> **Tema:** `solarized8` (light)

---

## General y Ventanas

| Atajo | Acción |
| --- | --- |
| `<leader>w` | Guardar archivo |
| `<leader>q` | Cerrar ventana actual |
| `<Esc>` | Limpiar resaltado de búsqueda |
| `<C-h/j/k/l>` | Moverse entre ventanas |
| `<S-h>` / `<S-l>` | Buffer anterior / siguiente |
| `<leader>bd` | Cerrar buffer actual |
| `<C-d>` / `<C-u>` | Bajar / subir media página (centrado) |
| `J` / `K` *(visual)* | Mover líneas seleccionadas abajo / arriba |
| `<leader>s` | Activar / desactivar corrector ortográfico |

---

## Archivos y Búsqueda

| Atajo | Acción |
| --- | --- |
| `-` o `<leader>e` | Explorador de archivos (`oil.nvim`) |
| `<leader>ff` | Buscar archivos (`mini.pick`) |
| `<leader>fg` | Buscar texto en el proyecto (`grep`) |
| `<leader>fb` | Buscar entre buffers abiertos |

---

## Templates de Papers (LaTeX)

| Atajo / Comando | Acción |
| --- | --- |
| `<leader>tm` o `:NewMathPaper [carpeta]` | Nuevo paper de **Matemáticas (SMF)** |
| `<leader>ta` o `:NewAstroPaper [carpeta]` | Nuevo paper de **Astronomía (arXiv)** |

---

## LaTeX (VimTeX)

| Atajo | Acción |
| --- | --- |
| `\ll` | Iniciar / detener compilación continua (`latexmk`) |
| `\lv` | Abrir o saltar al PDF en **Zathura** (SyncTeX) |
| `\lt` | Abrir tabla de contenidos / secciones |
| `\lk` | Detener compilación |
| `\lc` | Limpiar archivos auxiliares |
| `\le` | Ver errores / quickfix |

---

## Python

| Atajo | Acción |
| --- | --- |
| `<leader>r` | Guardar y ejecutar el script actual con `python3` |

---

## Autocompletado y Snippets

| Tecla *(modo Insert)* | Acción |
| --- | --- |
| `<Tab>` / `<S-Tab>` | Siguiente / anterior sugerencia o saltar en snippet |
| `<CR>` | Confirmar sugerencia |
| `<C-Space>` | Forzar menú de completado |

### Snippets de LaTeX (`tex`)
- `beg` → `\begin{env} ... \end{env}`
- `eq` → `\begin{equation} ... \end{equation}`
- `ali` → `\begin{align} ... \end{align}`
- `thm` → `\begin{theorem} ... \end{theorem}`
- `prf` → `\begin{proof} ... \end{proof}`
- `sec` / `ssec` → `\section{}` / `\subsection{}`
- `frac` → `\frac{}{}`
- `fig` → entorno `\begin{figure} ... \end{figure}`

### Snippets de Python (`python`)
- `main` → `def main(): ... if __name__ == "__main__":`
- `def` → definición de función
- `cls` → clase con `__init__`
