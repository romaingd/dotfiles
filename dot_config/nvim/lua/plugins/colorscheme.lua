-- Catppuccin (Mocha), matching the tmux status bar and Alacritty palette.
return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin-mocha",
    },
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      flavour = "mocha",
      background = { light = "latte", dark = "mocha" },
      transparent_background = false,
      -- Most integrations are auto-detected; these are the ones we actually run.
      integrations = {
        blink_cmp = true,
        gitsigns = true,
        lualine = true,
        mason = true,
        mini = { enabled = true },
        neotest = true,
        noice = true,
        notify = true,
        snacks = true,
        treesitter = true,
        which_key = true,
      },
    },
  },
}
