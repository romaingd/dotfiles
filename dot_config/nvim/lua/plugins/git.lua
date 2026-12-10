-- Git: hunk staging + blame (gitsigns), history/diffs (diffview), PRs (octo, via extra).
--
-- lazygit already covers repo surgery through the tmux popup (<leader>gg), so we
-- deliberately do NOT add neogit/fugitive: they would duplicate it.
return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      signs_staged_enable = true,
      current_line_blame = false, -- toggle with <leader>ghb; inline blame is noisy
      current_line_blame_opts = { delay = 400, virt_text_pos = "eol" },
    },
  },

  {
    -- Maintenance fork of sindrets/diffview.nvim (upstream has been dormant since 2024).
    -- Same commands, so anything you read about diffview applies.
    "dlyongemallo/diffview-plus.nvim",
    cmd = {
      "DiffviewOpen",
      "DiffviewFileHistory",
      "DiffviewClose",
      "DiffviewToggleFiles",
      "DiffviewFocusFiles",
      "DiffviewRefresh",
    },
    keys = {
      { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Diff Against HEAD" },
      { "<leader>gV", "<cmd>DiffviewOpen HEAD~1<cr>", desc = "Diff Against Previous Commit" },
      { "<leader>gf", "<cmd>DiffviewFileHistory %<cr>", desc = "File History (this file)" },
      { "<leader>gF", "<cmd>DiffviewFileHistory<cr>", desc = "Repo History (all commits)" },
      { "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Close Diff View" },
    },
  },

  -- GitLens habits: search commits, and commits touching the current file.
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>gC",
        function()
          Snacks.picker.git_log()
        end,
        desc = "Search All Commits",
      },
      {
        "<leader>gL",
        function()
          Snacks.picker.git_log_file()
        end,
        desc = "Search Commits Touching This File",
      },
    },
  },
}
