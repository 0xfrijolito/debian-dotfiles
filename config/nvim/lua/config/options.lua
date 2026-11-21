local opt = vim.opt

-- Apariencia y tema
opt.termguicolors = true
opt.background = "light"
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.showmode = false

-- Indentación por defecto (4 espacios, ideal para Python)
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.smartindent = true

-- Ajuste de líneas para documentos largos en LaTeX
opt.wrap = true
opt.linebreak = true
opt.breakindent = true

-- Búsqueda
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Portapapeles del sistema (usa xclip)
opt.clipboard = "unnamedplus"

-- Splits y archivos
opt.splitbelow = true
opt.splitright = true
opt.undofile = true
opt.swapfile = false
opt.updatetime = 250
opt.timeoutlen = 300

-- Conceal para símbolos matemáticos en LaTeX
opt.conceallevel = 2
opt.concealcursor = ""

-- Completado
opt.completeopt = { "menu", "menuone", "noselect" }
