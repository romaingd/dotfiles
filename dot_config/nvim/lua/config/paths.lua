-- Pure builders for "copy path"-style actions: they return strings and never touch
-- the clipboard, so they are easy to reason about (and to test).
local M = {}

---Current buffer path relative to the working directory.
function M.relative()
  return vim.fn.expand("%:.")
end

---Absolute path of the current buffer.
function M.absolute()
  return vim.fn.expand("%:p")
end

---`path:line`
function M.with_line()
  return ("%s:%d"):format(M.relative(), vim.fn.line("."))
end

---`path:line:col`
function M.with_line_col()
  return ("%s:%d:%d"):format(M.relative(), vim.fn.line("."), vim.fn.col("."))
end

---Run git and return its first output line, or nil when the command fails.
local function git(args)
  local out = vim.fn.systemlist(vim.list_extend({ "git" }, args))
  if vim.v.shell_error ~= 0 then
    return nil
  end
  return out[1]
end

---GitHub permanent link (commit SHA, so it survives later edits) to the current
---line, or to the selected range in visual mode. Mirrors GitLens' "Copy Remote
---File URL", e.g. https://github.com/o/r/blob/<sha>/src/f.py#L42-L57
---@return string|nil url, string|nil error
function M.github_permalink()
  local file = vim.api.nvim_buf_get_name(0)
  local tracked = git({ "ls-files", "--full-name", "--error-unmatch", file })
  if not tracked then
    return nil, "File is not tracked by git"
  end

  local remote = git({ "remote", "get-url", "origin" })
  if not remote then
    return nil, "Repository has no 'origin' remote"
  end

  local sha = git({ "rev-parse", "HEAD" })
  if not sha then
    return nil, "No commits yet"
  end

  local host, repo = remote:match("git@([^:]+):(.+)%.git$")
  if not host then
    host, repo = remote:match("https?://([^/]+)/(.+)%.git$")
  end
  if not host then
    return nil, "Cannot parse remote: " .. remote
  end

  local first, last = vim.fn.line("v"), vim.fn.line(".")
  if first > last then
    first, last = last, first
  end
  local anchor
  if vim.fn.mode():match("[vV\22]") and first ~= last then
    anchor = ("#L%d-L%d"):format(first, last)
  else
    anchor = ("#L%d"):format(vim.fn.line("."))
  end

  return ("https://%s/%s/blob/%s/%s%s"):format(host, repo, sha, tracked, anchor)
end

return M
