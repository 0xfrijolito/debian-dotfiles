local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Resaltar texto al copiar
autocmd("TextYankPost", {
  group = augroup("HighlightYank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ timeout = 150 })
  end,
})

-- Indentación de 2 espacios para LaTeX, BibTeX y Lua
autocmd("FileType", {
  group = augroup("TwoSpaceIndent", { clear = true }),
  pattern = { "tex", "plaintex", "bib", "lua" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
  end,
})

-- Configuración específica para LaTeX: omnicomplete de VimTeX y corrector en inglés
autocmd("FileType", {
  group = augroup("LatexSettings", { clear = true }),
  pattern = { "tex", "plaintex" },
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = "en"
  end,
})

-- Ejecutar script de Python actual con <leader>r
autocmd("FileType", {
  group = augroup("PythonRun", { clear = true }),
  pattern = "python",
  callback = function(ev)
    vim.keymap.set("n", "<leader>r", function()
      vim.cmd("write")
      local file = vim.fn.shellescape(vim.fn.expand("%:p"))
      vim.cmd("botright 12split | terminal python3 " .. file)
      vim.cmd("startinsert")
    end, { buffer = ev.buf, desc = "Ejecutar script Python" })
  end,
})
