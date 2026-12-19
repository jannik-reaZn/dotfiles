# herdr Cheat Sheet

Prefix: `Ctrl+s` (herdr's default is `Ctrl+b`)
Config: `~/.config/herdr/config.toml`. Reload with `<prefix> Shift+r`, check with `herdr config check`.
All defaults: `herdr --default-config`. Custom bindings in this repo are marked **(custom)**.

## Concepts

- **Workspace**: a project. Holds tabs.
- **Tab**: like a tmux window.
- **Pane**: a split inside a tab. Herdr detects coding agents running in panes.

## Workspaces

| Keys                | What             |
| ------------------- | ---------------- |
| `<prefix> Shift+n`  | New workspace    |
| `<prefix> w`        | Workspace picker |
| `<prefix> g`        | Go to...         |
| `<prefix> Shift+w`  | Rename           |
| `<prefix> Shift+d`  | Close            |

## Tabs

| Keys               | What              |
| ------------------ | ----------------- |
| `<prefix> c`       | New tab           |
| `<prefix> 1..9`    | Go to tab         |
| `<prefix> n` / `p` | Next / previous   |
| `<prefix> Shift+t` | Rename            |
| `<prefix> Shift+x` | Close tab         |

## Panes

| Keys               | What                                  |
| ------------------ | ------------------------------------- |
| `<prefix> %`       | Split side by side **(custom)**       |
| `<prefix> "`       | Split top / bottom **(custom)**       |
| `Ctrl+h/j/k/l`     | Move to pane, no prefix **(custom)**  |
| `<prefix> h/j/k/l` | Move to pane in that direction        |
| `<prefix> Tab`     | Next pane                             |
| `<prefix> z`       | Zoom pane / restore                   |
| `<prefix> r`       | Resize mode                           |
| `<prefix> Shift+p` | Rename pane                           |
| `<prefix> e`       | Edit scrollback                       |
| `<prefix> x`       | Close pane                            |

## Session and config

| Keys               | What                      |
| ------------------ | ------------------------- |
| `<prefix> q`       | Detach (keeps running)    |
| `<prefix> Shift+r` | Reload config             |
| `<prefix> ?`       | Help: all keybindings     |
| `<prefix> s`       | Settings                  |
| `<prefix> b`       | Toggle sidebar            |
| `<prefix> o`       | Open notification target  |

The mouse works for everything: click a pane to focus it, drag borders to resize.

**Neovim:** `Ctrl+h/j/k/l` is taken by herdr in every pane, including Neovim ones (unlike tmux there is no pass-through). Move between Neovim splits with `Ctrl+w h/j/k/l`.
