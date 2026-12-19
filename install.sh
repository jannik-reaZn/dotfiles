#!/usr/bin/env bash
# Idempotent installer for dev containers (used by the VS Code "dotfiles.installCommand").
# Installs missing tools (zsh, stow, tmux, neovim, lazygit and their helpers), sets up Oh My Zsh with
# Powerlevel10k, links the configs with stow, installs the tmux plugins and makes zsh the login shell.
set -euo pipefail
cd "$(dirname "$0")"

PACKAGES=(nvim tmux zsh lazygit opencode herdr-core)

SUDO=""
[ "$(id -u)" -ne 0 ] && SUDO="sudo"

APT_UPDATED=0
apt_install() {
    if [ "$APT_UPDATED" -eq 0 ]; then
        $SUDO apt-get update -qq
        APT_UPDATED=1
    fi
    $SUDO apt-get install -y -qq "$@"
}

install_neovim() {
    case "$(uname -m)" in
        x86_64) arch="x86_64" ;;
        aarch64 | arm64) arch="arm64" ;;
        *) echo "Unsupported architecture for neovim: $(uname -m)" >&2; return 1 ;;
    esac
    curl -fsSL "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-${arch}.tar.gz" \
        | $SUDO tar -xz -C /opt
    $SUDO ln -sf "/opt/nvim-linux-${arch}/bin/nvim" /usr/local/bin/nvim
}

install_lazygit() {
    case "$(uname -m)" in
        x86_64) arch="x86_64" ;;
        aarch64 | arm64) arch="arm64" ;;
        *) echo "Unsupported architecture for lazygit: $(uname -m)" >&2; return 1 ;;
    esac
    tag="$(curl -fsSLI -o /dev/null -w '%{url_effective}' https://github.com/jesseduffield/lazygit/releases/latest)"
    version="${tag##*/v}"
    curl -fsSL "https://github.com/jesseduffield/lazygit/releases/download/v${version}/lazygit_${version}_Linux_${arch}.tar.gz" \
        | $SUDO tar -xz -C /usr/local/bin lazygit
}

# --no-modify-path: .zshrc already adds ~/.opencode/bin, the installer would append a second line
install_opencode() {
    [ -x "$HOME/.opencode/bin/opencode" ] \
        || curl -fsSL https://opencode.ai/v2/install | bash -s -- --no-modify-path
}

# Clones a repo unless the given file from it is already there
clone_if_missing() {
    local url="$1" dir="$2" marker="$3"
    [ -f "$dir/$marker" ] || git clone -q --depth=1 "$url" "$dir"
}

install_oh_my_zsh() {
    local omz="$HOME/.oh-my-zsh"
    local custom="$omz/custom"
    # Cloned directly: the official installer would write its own ~/.zshrc
    clone_if_missing https://github.com/ohmyzsh/ohmyzsh "$omz" oh-my-zsh.sh
    clone_if_missing https://github.com/romkatv/powerlevel10k \
        "$custom/themes/powerlevel10k" powerlevel10k.zsh-theme
    clone_if_missing https://github.com/zsh-users/zsh-autosuggestions \
        "$custom/plugins/zsh-autosuggestions" zsh-autosuggestions.zsh
    clone_if_missing https://github.com/zsh-users/zsh-syntax-highlighting \
        "$custom/plugins/zsh-syntax-highlighting" zsh-syntax-highlighting.zsh
    # Fetch the git status daemon now instead of on the first prompt
    "$custom/themes/powerlevel10k/gitstatus/install"
}

# Slim images only ship C.UTF-8, but .zshrc wants en_US.UTF-8 (without UTF-8 the icons show as "?")
generate_locale() {
    locale -a | grep -qix 'en_US\.utf-\?8' && return
    $SUDO sed -i 's/^# *\(en_US.UTF-8 UTF-8\)/\1/' /etc/locale.gen
    $SUDO locale-gen en_US.UTF-8 >/dev/null
}

# Stow refuses to overwrite existing files (images often ship a ~/.zshrc), so move them away first
backup_conflicts() {
    local backup file target
    backup="$HOME/dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
    while IFS= read -r file; do
        target="$HOME/${file#*/}"
        # -ef: the target already is the repo file, e.g. linked by an earlier run
        if { [ -e "$target" ] || [ -L "$target" ]; } && [ ! "$target" -ef "$file" ]; then
            mkdir -p "$backup/$(dirname "${file#*/}")"
            mv "$target" "$backup/${file#*/}"
            echo "Moved existing $target to $backup/${file#*/}"
        fi
    done < <(git ls-files -- "${PACKAGES[@]}")
}

set_login_shell() {
    local user zsh_path
    user="$(id -un)"
    zsh_path="$(command -v zsh)"
    [ "$(getent passwd "$user" | cut -d: -f7)" = "$zsh_path" ] && return
    $SUDO chsh -s "$zsh_path" "$user" \
        || echo "Could not change the login shell, run: chsh -s $zsh_path" >&2
}

install_tmux_plugins() {
    local tpm_dir="$HOME/.config/tmux/plugins/tpm"
    # Check for the executable, not the folder, so an empty folder doesn't count as installed
    [ -x "$tpm_dir/tpm" ] || git clone -q --depth=1 https://github.com/tmux-plugins/tpm "$tpm_dir"
    # Installs the @plugin entries from tmux.conf; skips the ones already present
    "$tpm_dir/bin/install_plugins"
}

# Collect missing apt packages and install them in one go
APT_PACKAGES=()
need() { command -v "$1" >/dev/null || APT_PACKAGES+=("$2"); }
need git git
need curl curl
need zsh zsh
need locale-gen locales
need stow stow
need tmux tmux
need rg ripgrep
need fzf fzf
need unzip unzip
need xclip xclip
# On Debian/Ubuntu the fd binary is called fdfind
command -v fd >/dev/null || command -v fdfind >/dev/null || APT_PACKAGES+=(fd-find)
[ "${#APT_PACKAGES[@]}" -eq 0 ] || apt_install "${APT_PACKAGES[@]}"
command -v fd >/dev/null || $SUDO ln -s "$(command -v fdfind)" /usr/local/bin/fd

command -v nvim >/dev/null || install_neovim
command -v lazygit >/dev/null || install_lazygit
install_opencode

generate_locale
install_oh_my_zsh
backup_conflicts

mkdir -p "$HOME/.config"

# -R re-stows, so running this script multiple times is safe
stow -t "$HOME" -R "${PACKAGES[@]}"

# Needs the linked tmux.conf, so this runs after stow
install_tmux_plugins

set_login_shell
