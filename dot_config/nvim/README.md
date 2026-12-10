# Neovim

Managed by chezmoi (this directory is the source; `chezmoi apply` deploys it to
`~/.config/nvim`). Base is [LazyVim](https://lazyvim.org), configured by hand in a
handful of small files — nothing else is hidden.

## Layout

```
init.lua                  entry point; sets the Python LSP choice, then loads config
lazy-lock.json            pinned plugin versions (see "Updating")
lua/config/lazy.lua       bootstraps lazy.nvim and lists the LazyVim extras we use
lua/config/options.lua    editor options LazyVim does not set
lua/config/keymaps.lua    keymaps LazyVim does not provide
lua/config/autocmds.lua   wrapping for prose/Lean, reload on focus, yank highlight
lua/config/paths.lua      path/permalink builders used by the copy-* keymaps
lua/plugins/*.lua         one file per concern: python, lean, git, tmux, colorscheme
```

LazyVim's own defaults apply unless listed here: mouse enabled, `clipboard=unnamedplus`,
relative numbers, undo files, no line wrap, format-on-save, `<space>` as leader.

## What was chosen, and what was deliberately not

- **Python**: `ty` for types/navigation + `ruff` for lint/format, both installed with
  `uv tool install ruff ty` — deliberately *not* through mason, so the editor uses the
  same binaries (and versions) your shell and CI use. Format-on-save runs
  `ruff_fix` → `ruff_format` → `ruff_organize_imports`, anchored to the project root.
- **Lean**: `lean.nvim`, configured through `vim.g.lean_config`. LazyVim's `lang.lean`
  extra is *not* used because it calls `require("lean").setup()`, which lean.nvim no
  longer provides.
- **Lean highlighting**: lean.nvim's Vim syntax file (instant) plus Lean's own LSP
  semantic tokens (rich, same as VS Code). There is **no** tree-sitter parser for Lean:
  `tree-sitter-lean` is experimental with paused development, and has no registry entry
  in nvim-treesitter's `main` branch.
- **Git**: `gitsigns` (hunks/blame) + `diffview-plus` (history, per-file diffs) + `octo`
  (PR review). No neogit/fugitive — lazygit already covers repo surgery.
- **Debugging**: intentionally not configured yet. LazyVim does not install `nvim-dap`
  unless a language extra asks for it, so there is nothing to remove later; adding it
  means one plugin spec plus `nvim-dap-python`.
- Earlier LazyVim version 16.0.3 is pinned by the lockfile.

## Cheat sheet (VS Code habit → Neovim)

Leader is `<space>`. Press `<space>` and pause: which-key lists everything.

| You used to… | Here |
|---|---|
| Ctrl+P quick open | `<space>ff` files (root), `<space>fF` (cwd), `<space>fb` buffers, `<space>fr` recent |
| Ctrl+Shift+F search in files | `<space>sg` grep (root), `<space>sG` (cwd), `<space>sw` word under cursor |
| Find and replace across files | `<space>sr` (edit in a buffer, preview live) |
| Ctrl+E / quick text search | `<space>/` search history, `<space>sb` buffer lines |
| Ctrl+P `@` symbol in file | `<space>ss` |
| Ctrl+P `#` symbol in workspace | `<space>sS` |
| Ctrl+click / F12 definition | `gd` (also `gI` impl, `gy` type def, `gD` declaration) |
| Shift+F12 references | `gr`, then `]]`/`[[` or `<M-n>`/`<M-p>` to walk them |
| Hover / docstring | `K`; signature help `gK` |
| F2 rename symbol | `<space>cr` (live preview via inc-rename) |
| Ctrl+. code action | `<space>ca`; organize imports `<space>co` |
| Format document | on save; force with `<space>cf` |
| Problems panel | `<space>xx` (Trouble), buffer-only `<space>xX`, line `<space>cd` |
| Explorer sidebar | `<leader>e` (toggles), `<leader>E` for cwd |
| File rename/move in tree | inside the explorer: `a` add, `d` delete, `r` rename, `y`/`x` copy/cut, `p` paste |
| Tabs | bufferline on top; `Shift-h`/`Shift-l` prev/next, `<space>bd` close |
| Split editor | `Ctrl-w v` / `Ctrl-w s`, move panes with `Ctrl-h/j/k/l` (crosses into tmux) |
| Copy relative path (Ctrl+Alt+C) | `<space>fy`; absolute `<space>fY`; with line `<space>fl`; line:col `<space>fL` |
| GitLens copy remote URL | `<space>fG` (commit permalink, works on a visual range too) |
| GitLens line blame | `<space>ghb` toggle inline blame, `<space>ghB` full blame view |
| GitLens file history | `<space>gf` (this file), `<space>gF` (whole repo), `<space>gv` diff vs HEAD |
| GitLens search commits | `<space>gC` all commits, `<space>gL` commits touching this file |
| Stage hunk | `<space>ghs` stage, `<space>ghr` reset, `<space>ghp` preview |
| lazygit | `<space>gg` (opens in a tmux popup, like your `prefix g`) |
| GitHub PR review | `<space>gp` list PRs, `<space>gP` search, then `:Octo review start` |
| Integrated terminal | `<C-/>` toggle terminal, `<space>ft` float |
| Run a Lean goal view | lean.nvim: `<LocalLeader>i` toggles the infoview (`\i`), `\p` pins goals |

Yank/copy uses the system clipboard directly (wl-copy), so it works inside tmux too.

## Updating

```sh
nvim            # then :Lazy update
chezmoi add ~/.config/nvim/lazy-lock.json   # keep the pins in sync
chezmoi diff    # review, then commit the dotfiles repo
```

`mise` owns the Neovim binary (`aqua:neovim/neovim` in `~/.config/mise/config.toml`),
so `mise upgrade neovim` moves it forward. LSP servers except ruff/ty come from mason
(`:Mason`); formatters/linters that mason installed are listed there too.

## Adding a language

LazyVim extras do the heavy lifting (LSP + treesitter + formatter + linter):

1. Find the extra: `ls ~/.local/share/nvim/lazy/LazyVim/lua/lazyvim/plugins/extras/lang/`
2. Import it in `lua/config/lazy.lua`.
3. `:Lazy sync`.

For anything without an extra, add a spec in `lua/plugins/` with
`{ "neovim/nvim-lspconfig", opts = { servers = { myserver = {} } } }`.

## Troubleshooting

| Symptom | Check |
|---|---|
| An LSP does not start | `:checkhealth lsp`, `:LspInfo`; binaries must be on `$PATH` |
| Formatting does nothing | `:ConformInfo` — it shows which formatter ran, and why none did |
| Icons show as boxes | the terminal must use "FiraCode Nerd Font Mono" (set in `alacritty.toml`) |
| Lean has no diagnostics | start Neovim from the project root; check `lake --version` works in that shell |
| Plugin behaves oddly after an update | `:Lazy restore` (uses the pinned lockfile) |
| Something in this config broke | `:Lazy health` / `:checkhealth lazyvim` |
