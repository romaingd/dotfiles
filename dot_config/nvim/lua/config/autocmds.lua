-- Autocmds for things the plugins don't cover.
local augroup = vim.api.nvim_create_augroup("user_autocmds", { clear = true })

-- Prose-ish filetypes wrap; code does not (LazyVim sets nowrap globally).
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "lean", "markdown", "tex", "gitcommit", "text" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.spell = vim.bo.filetype ~= "lean"
  end,
})

-- Keep the file on disk in sync when you switch back to a terminal pane
-- (tmux `focus-events on` sends FocusGained).
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
  group = augroup,
  command = "checktime",
})

-- Highlight yanked text briefly.
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.hl.on_yank({ timeout = 150 })
  end,
})
