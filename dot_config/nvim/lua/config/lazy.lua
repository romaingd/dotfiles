-- Bootstrap lazy.nvim, then load LazyVim + our plugin specs.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },

    -- Language support (LazyVim "extras"). Names map to lua/lazyvim/plugins/extras/*.
    { import = "lazyvim.plugins.extras.lang.python" },
    -- Lean: configured by hand in plugins/lean.lua (LazyVim's lang.lean extra is
    -- incompatible with current lean.nvim — see the comment there).
    { import = "lazyvim.plugins.extras.lang.terraform" },
    { import = "lazyvim.plugins.extras.lang.yaml" },
    { import = "lazyvim.plugins.extras.lang.docker" },
    { import = "lazyvim.plugins.extras.lang.json" },
    { import = "lazyvim.plugins.extras.lang.toml" },

    -- Editor / workflow extras
    { import = "lazyvim.plugins.extras.editor.snacks_explorer" }, -- file tree sidebar
    { import = "lazyvim.plugins.extras.editor.inc-rename" }, -- live rename preview
    { import = "lazyvim.plugins.extras.util.octo" }, -- GitHub PR/issue review
    { import = "lazyvim.plugins.extras.util.gh" }, -- gh pickers (PR list, actions)

    { import = "plugins" },
  },
  defaults = {
    lazy = false,
    version = false,
  },
  install = { colorscheme = { "catppuccin", "habamax" } },
  checker = { enabled = true, notify = false },
  performance = {
    rtp = {
      disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
    },
  },
})
