local M = {}

local templates_root = vim.fn.stdpath("config") .. "/templates"

local function copy_template(template_name, target_dir)
  local src_dir = templates_root .. "/" .. template_name
  if vim.fn.isdirectory(src_dir) == 0 then
    vim.notify("No se encontró el template: " .. src_dir, vim.log.levels.ERROR)
    return
  end

  local dest_dir = (target_dir and target_dir ~= "") and vim.fn.fnamemodify(target_dir, ":p") or vim.fn.getcwd()
  dest_dir = dest_dir:gsub("/$", "")
  vim.fn.mkdir(dest_dir, "p")

  local files = vim.fn.readdir(src_dir)
  local copied = 0
  for _, fname in ipairs(files) do
    local src_file = src_dir .. "/" .. fname
    local dst_file = dest_dir .. "/" .. fname
    if vim.fn.filereadable(dst_file) == 0 then
      local ok, err = vim.uv.fs_copyfile(src_file, dst_file)
      if ok then
        copied = copied + 1
      else
        vim.notify("Error copiando " .. fname .. ": " .. tostring(err), vim.log.levels.ERROR)
      end
    end
  end

  local main_tex = dest_dir .. "/main.tex"
  if vim.fn.filereadable(main_tex) == 1 then
    vim.cmd("cd " .. vim.fn.fnameescape(dest_dir))
    vim.cmd("edit " .. vim.fn.fnameescape(main_tex))
  end

  vim.notify(
    string.format("Template '%s' listo en %s (%d archivos copiados)", template_name, dest_dir, copied),
    vim.log.levels.INFO
  )
end

local function create_paper_interactive(template_name, label, arg_dir)
  if arg_dir and arg_dir ~= "" then
    copy_template(template_name, arg_dir)
    return
  end

  vim.ui.input({
    prompt = string.format("Carpeta para %s (vacío = directorio actual): ", label),
    completion = "dir",
  }, function(input)
    if input == nil then
      return
    end
    copy_template(template_name, input)
  end)
end

vim.api.nvim_create_user_command("NewMathPaper", function(opts)
  create_paper_interactive("math", "paper de Matemáticas (SMF)", opts.args)
end, {
  nargs = "?",
  complete = "dir",
  desc = "Crear proyecto LaTeX con template SMF Mathematics Article",
})

vim.api.nvim_create_user_command("NewAstroPaper", function(opts)
  create_paper_interactive("astro", "paper de Astronomía (arXiv)", opts.args)
end, {
  nargs = "?",
  complete = "dir",
  desc = "Crear proyecto LaTeX con template arXiv Technical Report",
})

return M
