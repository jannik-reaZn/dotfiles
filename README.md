# dotfiles

Neovim (LazyVim), tmux, zsh (Oh My Zsh + Powerlevel10k) and OpenCode and herdr configuration, managed with
[GNU Stow](https://www.gnu.org/software/stow/). The real files live in this repo and are
symlinked into the home directory.

## Layout

Each top-level folder is a stow package. Its inner path mirrors the location under `~`.

```
nvim/.config/nvim/   -> ~/.config/nvim
tmux/.config/tmux/   -> ~/.config/tmux
zsh/.zshrc           -> ~/.zshrc
zsh/.p10k.zsh        -> ~/.p10k.zsh
opencode/.config/opencode/ -> ~/.config/opencode
herdr-core/.config/herdr-core/ -> ~/.config/herdr-core
```

Cheat sheets: `nvim/.config/nvim/KEYMAPS.md`, `tmux/.config/tmux/KEYMAPS.md`.

## Not synced (on purpose)

- `~/.zshenv` (not needed for now)
- `~/.zsh_history`, `~/.zcompdump*` and other generated files
- `~/.oh-my-zsh` and its theme and plugin clones (reinstalled, see below)
- The tools themselves: nvm, miniforge (conda), cargo/rust, node, and so on. `.zshrc` only
  contains the lines that load them, each guarded, so a missing tool prints no error.
- `~/.config/opencode/service.json`: the password of OpenCode's background service. OpenCode creates
  it on each machine; it is a secret, so it is in `.gitignore`.
- Machine-specific zsh settings go in `~/.zshrc.local` (loaded if present; it lives outside the repo,
  so it is never committed).

## Automatic setup (Debian/Ubuntu, dev containers)

```sh
~/dotfiles/install.sh
```

Installs the following tools and links them with stow.

- Oh My Zsh
- Powerlevel10k
- zsh-autosuggestions
- OpenCode (v2)

Installs the tmux plugins and makes zsh the login shell. Existing files in the way are moved to `~/dotfiles-backup/`. Safe to run again.

## Manual setup on a new machine

### 1. Prerequisites

Install with the system package manager:

- `git`, `curl`, `stow`, `zsh`, `tmux`, `ripgrep`, `fd` (Debian/Ubuntu: package `fd-find`, binary `fdfind`, link it as `fd`)
- `neovim` **0.11 or newer**
- `node` (needed by several Neovim language servers)
- A **Nerd Font** set in the terminal (needed for the prompt and Neovim icons).
  In Windows Terminal this is a setting on the Windows side, not inside WSL.

Optional, only if you want them (the `.zshrc` skips them when missing): nvm, miniforge (conda), rust (cargo).

### 2. Zsh as login shell

```sh
chsh -s "$(which zsh)"
```

### 3. Oh My Zsh, theme and plugin

Keep the installer from overwriting the config:

```sh
RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ~/.oh-my-zsh/custom/themes/powerlevel10k

git clone https://github.com/zsh-users/zsh-autosuggestions \
  ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions

git clone https://github.com/zsh-users/zsh-syntax-highlighting \
  ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
```

OpenCode (`.zshrc` already puts it on the PATH):

```sh
curl -fsSL https://opencode.ai/v2/install | bash -s -- --no-modify-path
```

### 4. Clone this repo

```sh
git clone https://github.com/jannik-reaZn/dotfiles.git ~/dotfiles
```

### 5. Link the configs

Stow refuses to overwrite existing files. Move away anything that is already there:

```sh
mkdir -p ~/old-config
mv ~/.zshrc ~/.p10k.zsh ~/old-config/ 2>/dev/null
mv ~/.config/nvim ~/.config/tmux ~/.config/opencode ~/.config/herdr-core ~/old-config/ 2>/dev/null
```

Preview, then apply:

```sh
cd ~/dotfiles
stow -nv nvim tmux zsh lazygit opencode herdr-core
stow nvim tmux zsh lazygit opencode herdr-core
```

### 6. First start

1. Open a new terminal. The Powerlevel10k prompt should appear.
2. Run `nvim` once and wait. LazyVim installs plugins, treesitter parsers and the language servers (Mason).
   Check with `:Mason` and `:Lazy`.
3. Run `tmux`.

If you linked the configs manually, install TPM and the tmux plugins once (`install.sh` does this for you):

```sh
git clone --depth=1 https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
~/.config/tmux/plugins/tpm/bin/install_plugins
```

## Daily use

Edit the files in place (`~/.zshrc`, `~/.config/nvim/...` are the repo files). Then:

```sh
cd ~/dotfiles && git add -p && git commit && git push
```

- After `:Lazy update` in Neovim, commit the changed `lazy-lock.json` too.
- To track another config: create `~/dotfiles/<name>/<path as under ~>`, then `stow <name>`.

## Troubleshooting

- **"existing target is not owned by stow"**: a real file is in the way. Move it away and run stow again.
- **A tool replaced a symlink with a normal file** (for example `p10k configure`): `git status` shows no
  change. Move the new file into `~/dotfiles/zsh/` and run `stow zsh` again.
- **Prompt shows boxes or question marks**: the terminal font is not a Nerd Font.
- **Prompt does not load**: check `~/.oh-my-zsh/custom/themes/powerlevel10k` exists.
- **Neovim file finder fails**: `fd` is missing (on Debian/Ubuntu the binary is called `fdfind`).
- **Neovim plugins or servers missing**: run `:Lazy sync` and `:Mason`.
