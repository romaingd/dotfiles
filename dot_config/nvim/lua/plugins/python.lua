-- Python: ty for types/navigation, ruff for lint + format.
--
-- Both are installed with `uv tool install ruff ty` (~/.local/bin) rather than by
-- mason, so the editor uses the same binary your shell does. `mason = false` tells
-- LazyVim to enable the server without asking mason to install its own pinned copy.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ty = { mason = false },
        ruff = { mason = false },
        -- LazyVim defaults to pyright; we want exactly one type checker.
        pyright = { enabled = false },
        basedpyright = { enabled = false },
      },
    },
  },

  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        -- Order matters: fix, then format, then sort imports.
        python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
      },
      formatters = {
        -- Anchor to the project root so ruff picks up the right pyproject.toml
        -- even when the buffer lives in a subdirectory.
        ruff_fix = { require_cwd = true },
        ruff_format = { require_cwd = true },
        ruff_organize_imports = { require_cwd = true },
      },
    },
  },
}
