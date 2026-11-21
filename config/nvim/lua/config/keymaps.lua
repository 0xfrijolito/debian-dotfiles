local map = vim.keymap.set

-- Limpiar resaltado de búsqueda con Esc
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Limpiar búsqueda" })

-- Guardar y salir rápido
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Guardar archivo" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Cerrar ventana" })

-- Navegación natural en líneas largas (wrapped)
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Navegar entre ventanas
map("n", "<C-h>", "<C-w>h", { desc = "Ventana izquierda" })
map("n", "<C-j>", "<C-w>j", { desc = "Ventana inferior" })
map("n", "<C-k>", "<C-w>k", { desc = "Ventana superior" })
map("n", "<C-l>", "<C-w>l", { desc = "Ventana derecha" })

-- Navegar entre buffers
map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Buffer anterior" })
map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Buffer siguiente" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Cerrar buffer" })

-- Centrar cursor al desplazarse
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Mover líneas seleccionadas en modo visual
map("v", "J", ":m '>+1<CR>gv=gv", { silent = true, desc = "Mover línea abajo" })
map("v", "K", ":m '<-2<CR>gv=gv", { silent = true, desc = "Mover línea arriba" })

-- Mantener selección al indentar
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Ortografía (toggle)
map("n", "<leader>s", "<cmd>setlocal spell!<CR>", { desc = "Alternar corrector ortográfico" })

-- Templates de papers LaTeX
map("n", "<leader>tm", "<cmd>NewMathPaper<CR>", { desc = "Nuevo paper de Matemáticas (SMF)" })
map("n", "<leader>ta", "<cmd>NewAstroPaper<CR>", { desc = "Nuevo paper de Astronomía (arXiv)" })
