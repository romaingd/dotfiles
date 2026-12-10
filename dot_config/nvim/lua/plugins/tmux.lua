-- Seamless <C-h/j/k/l> across Neovim splits AND tmux panes.
--
-- LazyVim maps these to <C-w>h/j/k/l already; the plugin replaces them so that when
-- there is no split in that direction, the key is forwarded to tmux instead.
-- Your keyd Alt+hjkl layer is unrelated (it emits arrow keys), so nothing collides.
return {
  {
    "christoomey/vim-tmux-navigator",
    -- We register the mappings ourselves so they can carry descriptions and win
    -- over LazyVim's built-in <C-h/j/k/l>.
    init = function()
      vim.g.tmux_navigator_no_mappings = 1
    end,
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Go to Left Window/Pane" },
      { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Go to Lower Window/Pane" },
      { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Go to Upper Window/Pane" },
      { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Go to Right Window/Pane" },
    },
  },
}
