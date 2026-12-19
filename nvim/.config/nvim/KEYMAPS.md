# LazyVim Cheat Sheet

`<leader>` = **Space**. Press it and wait: **which-key** shows every available follow-up key.
Add your own findings at the bottom (“My notes”).

```python
def func(bla: int):
  pass
```

## Discovering things

| Keys                           | What                          |
| ------------------------------ | ----------------------------- |
| `<leader>` (wait)              | which-key popup of all groups |
| `<leader>sk`                   | Search all keymaps            |
| `<leader>sh`                   | Search help                   |
| `<leader>sc` / `<leader>:`     | Command history /             |
|                                | command picker                |
| `<leader>l`                    | Lazy (plugin manager)         |
| `<leader>cm` or `:Mason`       | Mason (LSP / formatter        |
|                                | installer)                    |
| `:LazyExtras`                  | Enable language/tool extras   |
| `:LazyHealth` / `:checkhealth` | Diagnose problems             |
| `:LspInfo`                     | LSPs attached to this buffer  |

## My custom changes

| Keys                  | What                               |
| --------------------- | ---------------------------------- |
| `<leader>w`           | **Save** file                      |
| `<leader>W` + key     | Window commands (was `<leader>w`): |
|                       | d close, m zoom, 0-9 go to window  |
| `jj` (insert)         | Escape                             |
| `<leader>e`           | File explorer (oil, floating)      |
| `<C-w>`               | Close current buffer. Window       |
|                       | prefix is now `<leader>W`          |
| `<C-p>`               | Fuzzy find files                   |
|                       | (also `<leader><space>`)           |
| `<S-Tab>`             | Previous buffer (tab);             |
|                       | next is `<S-l>`                    |

## Files and search

| Keys                        | What                      |
| --------------------------- | ------------------------- |
| `<leader><space>`           | Find files (project root) |
| `<leader>ff` / `<leader>fF` | Find files (root / cwd)   |
| `<leader>fr`                | Recent files              |
| `<leader>/`                 | Grep in project           |
| `<leader>sw`                | Grep word under cursor    |
| `<leader>e`                 | Oil explorer (root dir)   |

### Oil

Oil shows a directory as an editable buffer. Change the lines with normal Vim commands, then
save with `:w` (or `<leader>w`) and confirm to apply the changes to the filesystem.

- Create: add a new line with the name (end with `/` for a directory).
- Rename: edit the name (`cw`, `ci"`, …).
- Delete: delete the line (`dd`).
- Move: cut the line (`dd`), go to another oil buffer, paste (`p`), save.
- Copy: yank the line (`yy`), paste (`p`) in the target directory, save.

| Keys    | What                          |
| ------- | ----------------------------- |
| `<CR>`  | Open file / enter directory   |
| `-`     | Go to parent directory        |
| `<C-s>` | Open in vertical split        |
| `<C-h>` | Open in horizontal split      |
| `<C-t>` | Open in new tab               |
| `<C-p>` | Preview file                  |
| `<C-l>` | Refresh                       |
| `_`     | Open cwd                      |
| `` ` `` | Set cwd to this directory     |
| `g.`    | Toggle hidden files (shown by default) |
| `gs`    | Change sort                   |
| `gx`    | Open with external program    |
| `g?`    | Help (all keys)               |
| `<C-c>` | Close oil                     |

## Buffers

Open files are buffers, shown as tabs in the bufferline at the top.

| Keys              | What                        |
| ----------------- | --------------------------- |
| `<S-h>` / `<S-l>` | Previous / next buffer      |
|                   | (`<S-Tab>` also goes back)  |
| `<leader>,`       | Buffer picker               |
|                   | (fuzzy-switch open buffers) |
| `<leader>bd`      | Close the current buffer    |
| `<C-w>`           | Close current buffer        |
|                   | (normal and insert mode)    |
| `<leader>bo`      | Close all other buffers     |
| `<leader>ba`      | Close all buffers           |

## Code / LSP (the VS Code stuff)

| Keys              | What                               |
| ----------------- | ---------------------------------- |
| `gd`              | Go to definition                   |
| `gr`              | References                         |
| `gI`              | Go to implementation               |
| `gy`              | Go to type definition              |
| `K`               | Hover docs                         |
| `gK`              | Signature help                     |
| `<leader>ca`      | Code action (quick fix, import, …) |
| `<leader>cr`      | Rename symbol                      |
| `<leader>cf`      | Format file                        |
| `<leader>cd`      | Line diagnostics                   |
| `<leader>cl`      | LSP info                           |
| `<leader>ss`      | Symbols in file (outline-like)     |
| `<leader>sS`      | Symbols in workspace               |
| `<leader>xx`      | Diagnostics list (Trouble)         |
| `]d` / `[d`       | Next / previous diagnostic         |
| `]e` / `[e`       | Next / previous error              |
| `<C-o>` / `<C-i>` | Jump back / forward (after `gd`)   |

## Completion (blink.cmp)

| Keys                        | What                              |
| --------------------------- | --------------------------------- |
| `<C-space>`                 | Open completion / docs            |
| `<C-n>` / `<C-p>` or arrows | Navigate                          |
| `<CR>` or `<C-y>`           | Accept                            |
| `<C-e>`                     | Close                             |
| `<Tab>` / `<S-Tab>`         | Jump through snippet placeholders |

## Windows, splits, tabs

| Keys                       | What                     |
| -------------------------- | ------------------------ |
| `<C-h/j/k/l>`              | Move between windows and |
|                            | tmux panes               |
| `<leader>-` / `<leader>\|` | Split below / right      |
| `<leader>Wd`               | Close window             |
| `<leader>Wm`               | Zoom / maximize window   |
| `<C-Up/Down/Left/Right>`   | Resize window            |
| `<leader><tab><tab>`       | New tab                  |
| `<leader><tab>]` / `[`     | Next / previous tab      |

## Editing

| Keys                        | What                             |
| --------------------------- | -------------------------------- |
| `<A-j>` / `<A-k>`           | Move line / selection down / up  |
| `J` / `K` (visual mode)     | Move selected lines down / up    |
| `gcc`                       | Toggle comment line              |
| `gc` (visual)               | Toggle comment selection         |
| `gsa` / `gsd` / `gsr`       | Surround: add / delete / replace |
| `s` + 2 chars               | Flash: jump anywhere on screen   |
| `<C-s>`                     | Save (also works in insert mode) |
| `<leader>qq`                | Quit all                         |
| `<leader>uw`                | Toggle word wrap                 |
| `<leader>us`                | Toggle spell check               |
| `<leader>ur`                | Clear search highlight / redraw  |
| `<leader>uf`                | Toggle format on save            |
| `<leader>ul` / `<leader>uL` | Toggle line / relative numbers   |

## Git

| Keys                          | What                                |
| ----------------------------- | ----------------------------------- |
| `<leader>gg`                  | Lazygit (needs `lazygit` installed) |
| `<leader>gs`                  | Git status picker                   |
| `<leader>gb`                  | Git blame line                      |
| `]h` / `[h`                   | Next / previous hunk                |
| `<leader>ghs` / `<leader>ghr` | Stage / reset hunk                  |
| `<leader>ghp`                 | Preview hunk                        |

### Neogit

Git status screen for staging, committing, branching and syncing.

Typical workflow:

1. Open it with `<leader>gn`.
2. Move between files with `j` / `k`. Press `<Tab>` on a file to show its changes.
3. With changes expanded, jump between blocks with `{` / `}`.
4. Stage with `s` on a file or a block. For single lines, select them with `V`, then press `s`.
5. To unstage, go to the staged section and press `u`.
6. Commit with `c c`, write the message, then press `<C-c><C-c>`.
7. Push with `P u`, or `P p` for a new branch. Close Neogit with `q`.

| Keys          | What                                 |
| ------------- | ------------------------------------ |
| `<leader>gn`  | Open Neogit status                   |
| `j` / `k`     | Move down / up                       |
| `<Tab>`       | Expand / collapse inline diff        |
| `{` / `}`     | Previous / next block of changes     |
| `s` / `u`     | Stage / unstage item or selection    |
| `<C-s>` / `U` | Stage all / unstage all              |
| `<CR>`        | Open file (return with `<leader>gn`) |
| `<C-t>`       | Open file in a new tab page          |
| `\|`          | Open file in a vertical split        |
| `<C-r>`       | Refresh                              |
| `c c`         | Write a commit                       |
| `<C-c><C-c>`  | Confirm commit message               |
| `<C-c><C-k>`  | Abort commit                         |
| `P u` / `p u` | Push to / pull from upstream         |
| `P p`         | Push to push remote (new branch)     |
| `f a`         | Fetch all remotes                    |
| `b b` / `b c` | Switch branch / create and switch    |
| `l l`         | Log of current branch                |
| `x`           | **Discard** change (destructive)     |
| `?` / `q`     | Help / close                         |

### Diffview

Side-by-side diffs, opened from within Neogit.

Typical workflow:

1. In Neogit (`<leader>gn`), press `d u` to see unstaged changes.
2. Cycle through changed files with `<Tab>` / `<S-Tab>`.
3. Within a file, jump between changes with `]c` / `[c`.
4. To stage the whole file, focus the file list with `<leader>e`, select the file and press `-`.
   Pressing `-` on a staged file unstages it. These keys work only in the file list.
5. To stage only some blocks or lines, close Diffview and stage them in Neogit.
6. Close with `<leader>gq` to return to Neogit, then commit with `c c`.

| Keys                   | What                                   |
| ---------------------- | -------------------------------------- |
| `d u` (in Neogit)      | Open unstaged changes                  |
| `d s` (in Neogit)      | Open staged changes                    |
| `d w` (in Neogit)      | Open worktree changes                  |
| `d d` (in Neogit)      | Open diff of item under cursor         |
| `<Tab>` / `<S-Tab>`    | Next / previous file                   |
| `]c` / `[c`            | Next / previous change                 |
| `<leader>e`            | Focus file list                        |
| `<leader>b`            | Show / hide file list                  |
| `<CR>` (file list)     | Show diff of selected file             |
| `-` or `s` (file list) | Stage / unstage file                   |
| `S` / `U` (file list)  | Stage all / unstage all                |
| `R` (file list)        | Refresh                                |
| `X` (file list)        | **Restore** file (can discard changes) |
| `gf`                   | Open the file for editing              |
| `g?`                   | Help                                   |
| `<leader>gq`           | Close Diffview                         |

## Debugging (nvim-dap)

| Keys                          | What                              |
| ----------------------------- | --------------------------------- |
| `<leader>db`                  | Toggle breakpoint                 |
| `<leader>dB`                  | Conditional breakpoint            |
| `<leader>dc`                  | Start / continue                  |
| `<leader>dC`                  | Run to cursor                     |
| `<leader>dO`                  | Step over                         |
| `<leader>di`                  | Step into                         |
| `<leader>do`                  | Step out                          |
| `<leader>dl`                  | Run last debug config             |
| `<leader>dt`                  | Terminate session                 |
| `<leader>dP`                  | Pause                             |
| `<leader>du`                  | Toggle debug UI                   |
|                               | (scopes, stack, watches)          |
| `<leader>de`                  | Eval expression (normal / visual) |
| `<leader>dw`                  | Hover variable under cursor       |
| `<leader>dr`                  | Toggle REPL                       |
| `<leader>dj` / `<leader>dk`   | Move down / up the stack frames   |
| `<leader>dPt` / `<leader>dPc` | Python: debug test                |
|                               | method / class                    |

Workflow: set a breakpoint with `<leader>db`, press `<leader>dc` and pick "Launch file" (Python uses debugpy, installed via Mason). The UI opens automatically. `<leader>dP` is also the prefix for `dPt`/`dPc`, so which-key waits briefly before pausing.

## Testing (neotest)

| Keys         | What                            |
| ------------ | ------------------------------- |
| `<leader>tr` | Run the test under the cursor   |
| `<leader>td` | Debug the test under the cursor |
| `<leader>tt` | Run all tests in the file       |
| `<leader>tT` | Run all test files              |
| `<leader>tl` | Run the last test again         |
| `<leader>tS` | Stop the run                    |
| `<leader>to` | Show test output                |
| `<leader>tO` | Toggle output panel             |
| `<leader>ts` | Toggle test summary             |
| `<leader>tw` | Watch file, rerun on changes    |

Works for Rust (rustaceanvim), Python (neotest-python) and TypeScript / Vue (Vitest). The test runner must be installed in the project.

## Terminal

| Keys                  | What                     |
| --------------------- | ------------------------ |
| `<C-/>`               | Toggle floating terminal |
| `<C-/>` (in terminal) | Hide it                  |
| `<C-\><C-n>`          | Terminal normal mode     |

## Language-specific

- **Rust**: `<leader>cR` code action grouping (rustaceanvim), `<leader>dr` debug runnables (in Rust buffers; elsewhere it toggles the DAP REPL). Cargo.toml completion via crates.nvim.
- **TypeScript / Vue**: `<leader>co` organize imports, `<leader>cM` add missing imports, `<leader>cu` remove unused imports. For Vue, both `vue_ls` and `vtsls` should be attached (`:LspInfo`).
- **Python**: `<leader>cv` select virtualenv (venv-selector). Ruff formats and lints, ty is the language server and does types.

## Vim tricks worth learning

- `ciw` change word, `ci"` change inside quotes, `dap` delete paragraph, `vi{` select inside braces
- `%` jump to matching bracket, `*` search word under cursor, `.` repeat last change
- `u` / `<C-r>` undo / redo
- `zz` center cursor line, `zc` / `zo` close / open fold
- `gg` / `G` top / bottom, `{` / `}` paragraph jumps
- Macros: `qa` … `q` record to register a, `@a` replay
- `:%s/old/new/gc` replace with confirmation

## My notes

-
