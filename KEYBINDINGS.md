# Keybindings I deliberately use (one layer per section; keep it short)

## keyd (system-wide)
- Caps: tap = Esc, hold = Ctrl
- Esc key is not remapped (Caps tap is the usual Esc)

## ddterm (GNOME extension)
- F12: toggle the drop-down terminal (attached to tmux session `main`)

## tmux (prefix C-b)
- prefix f: project switcher (fzf over zoxide) → one session per project
- prefix g: lazygit popup
- prefix C-s: synchronize panes
- prefix [ : copy mode (vi keys; v select, y copy to clipboard, / search)
- monitor-bell: a window name flagged in the status bar = an agent wants you
- Ctrl-h/j/k/l: move between panes (and Neovim splits, in one motion)
- prefix | / -: split horizontally / vertically; prefix h/j/k/l: move; windows start at 1

## Neovim (leader = space; press it and pause for which-key)
- C-h/j/k/l: splits and tmux panes in one motion
- Space Space: find files · Space sg: grep · Space ss / sS: symbols in file / workspace
- gd / gr / K: definition / references / hover · Space cr: rename · Space ca: code action
- Space cf: format now (format-on-save is already on) · Space cd: line diagnostics · Space xx: problems
- Space e: file explorer · Space gg: lazygit · Space gp: PRs · Space gf / gF: file / repo history
- Space gg / gf / gv / gC / gL: lazygit / file history / diff vs HEAD / search commits / this file's commits
- Space ghb: toggle line blame (GitLens-style)
- Space fy / fY / fl / fG: copy relative path / absolute / path:line / GitHub permalink
- Space bd: close buffer · Shift-h / Shift-l: previous / next buffer · Space uw: toggle wrap

## zsh
- Ctrl-R: fuzzy history   Ctrl-T: fuzzy file   Alt-C: fuzzy cd   Tab: fzf-tab completion
- Up/Down: history by typed prefix   z <fragment>: jump to a directory   zi: interactive jump
- Ctrl-Left/Right: word movement   Ctrl-W: delete word back (stops at /)

## git aliases
ga gb gc gcam gco gswc grs gl gp glol glg (see dot_config/zsh/aliases.zsh)
