-- Options that LazyVim does not already set. LazyVim's own defaults (mouse, clipboard,
-- undofile, relative numbers, signcolumn, no wrap) are in lazyvim/config/options.lua.
local opt = vim.opt

opt.winborder = "rounded" -- LSP hovers, diagnostics and pickers get a border
opt.confirm = true -- ask before quitting with unsaved changes (VS Code-like)
opt.inccommand = "split" -- live preview of :s/…/…/
opt.splitright = true
opt.splitbelow = true
opt.jumpoptions = "view" -- keep folds/view when jumping from a picker

-- Neovim ships no `lein`-style filetype detection for these:
vim.filetype.add({
  pattern = {
    [".*%.tfvars"] = "terraform",
    ["pyproject%.toml"] = "toml",
  },
})

-- Show the 100-column ruler where the style guide actually has one.
-- (Your VS Code uses rewrap.wrappingColumn = 100.)
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("user_colorcolumn", { clear = true }),
  pattern = { "python", "lean", "rust", "go", "lua", "markdown" },
  callback = function()
    vim.opt_local.colorcolumn = "100"
  end,
})
