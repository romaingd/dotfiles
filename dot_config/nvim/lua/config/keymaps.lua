-- Keymaps. LazyVim already provides the bulk (press <leader> and wait for which-key);
-- this file only adds what it lacks, plus a few VS Code habits worth keeping.
local paths = require("config.paths")
local map = vim.keymap.set

---Copy `text` to the system clipboard (:h clipboard). wl-copy is used directly,
---so this works from inside tmux and from a plain terminal alike.
local function yank(text, what)
  if not text then
    return
  end
  vim.fn.setreg("+", text)
  vim.notify(("Copied %s: %s"):format(what, text))
end

-- ── copy paths (VS Code's Ctrl+Alt+C, widened) ────────────────────────────
local function copy_path(builder, what)
  return function()
    yank(builder(), what)
  end
end

map({ "n", "x" }, "<leader>fy", copy_path(paths.relative, "relative path"), { desc = "Copy Relative Path" })
map({ "n", "x" }, "<leader>fY", copy_path(paths.absolute, "absolute path"), { desc = "Copy Absolute Path" })
map({ "n", "x" }, "<leader>fl", copy_path(paths.with_line, "path:line"), { desc = "Copy Path With Line" })
map({ "n", "x" }, "<leader>fL", copy_path(paths.with_line_col, "path:line:col"), { desc = "Copy Path With Line:Col" })
map({ "n", "x" }, "<leader>fG", function()
  local url, err = paths.github_permalink()
  if not url then
    vim.notify(err, vim.log.levels.WARN)
    return
  end
  yank(url, "GitHub permalink")
end, { desc = "Copy GitHub Permalink" })

-- ── git: lazygit in a tmux popup, mirroring your prefix+g ─────────────────
-- Inside tmux the popup is what you already know; outside tmux fall back to a float.
map("n", "<leader>gg", function()
  local cwd = vim.fn.getcwd()
  if vim.env.TMUX then
    vim.fn.system({ "tmux", "display-popup", "-EE", "-w", "90%", "-h", "90%", "-d", cwd, "lazygit" })
    vim.cmd("redraw!")
  else
    require("snacks").terminal.open("lazygit", { cwd = cwd })
  end
end, { desc = "Lazygit (popup)" })

-- ── quality of life ──────────────────────────────────────────────────────
map("n", "<leader>uw", function() -- toggle wrapping without editing options.lua
  vim.wo.wrap = not vim.wo.wrap
  vim.wo.linebreak = vim.wo.wrap
end, { desc = "Toggle Wrap" })
