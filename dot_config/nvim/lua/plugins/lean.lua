-- Lean 4 support via lean.nvim.
--
-- We do NOT use LazyVim's `lang.lean` extra: it configures the plugin with
-- `opts = {...}`, i.e. it calls `require("lean").setup(opts)` — but lean.nvim no
-- longer exposes `setup()`. Configuration goes through `vim.g.lean_config`, which
-- must be set before the plugin loads (hence `init`).
--
-- Highlighting: lean.nvim's own syntax file (immediate) plus Lean LSP semantic
-- tokens (rich, same as VS Code). No tree-sitter parser is involved — upstream
-- tree-sitter-lean is experimental with paused development.
return {
  {
    "Julian/lean.nvim",
    event = { "BufReadPre *.lean", "BufNewFile *.lean" },
    dependencies = { "nvim-lua/plenary.nvim" },
    init = function()
      ---@type lean.Config
      vim.g.lean_config = {
        -- Lean's own keymaps: <LocalLeader>i toggles the infoview, <LocalLeader>p pins, etc.
        mappings = true,

        -- Unicode abbreviations: typing \forall inserts ∀. Lean is unreadable without them.
        abbreviations = {
          enable = true,
          leader = "\\",
        },

        -- Goals window, opened automatically in a bottom split (VS Code-like).
        infoview = {
          autoopen = true,
          width = 50,
          height = 20,
          horizontal_position = "bottom",
        },

        -- Start elaborating as soon as you stop typing rather than after a debounce;
        -- drop this if a large Mathlib checkout feels sluggish while editing.
        lsp = {
          init_options = {
            editDelay = 0,
            hasWidgets = true,
          },
        },

        -- Elaboration progress in the corner, like VS Code's progress spinner.
        progress_bars = { enable = true },
      }
    end,
  },
}
