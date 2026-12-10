-- Neovim entry point. Everything real lives in lua/config/ and lua/plugins/.
--
-- These globals must be set *before* lazy.nvim imports plugin specs:
-- the LazyVim python extra reads them at import time.
vim.g.lazyvim_python_lsp = "ty" -- Astral's type checker (instead of pyright)
vim.g.lazyvim_python_ruff = "ruff" -- ruff server (instead of the deprecated ruff_lsp)

require("config.lazy")
