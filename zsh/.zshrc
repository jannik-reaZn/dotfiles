# `podman exec -it` does not forward the host terminal's TERM and COLORTERM, so the container
# falls back to plain "xterm" (8 colors) and the prompt loses its colors.
[[ -z $TERM || $TERM == (dumb|xterm|linux) ]] && export TERM=xterm-256color
[[ -z $COLORTERM && $TERM == (xterm|tmux|screen)-256color ]] && export COLORTERM=truecolor

# UTF-8 locale, without it the prompt and tmux icons show as "?". Containers often lack
# en_US.UTF-8 (install.sh generates it), so fall back to C.UTF-8. Must be set before the theme loads.
export LANG=en_US.UTF-8
locale -a 2>/dev/null | grep -qix 'en_US\.utf-\?8' || export LANG=C.UTF-8

# Powerlevel10k instant prompt: shows the prompt right away while the rest of this file loads.
# Must stay near the top. Anything that asks for input (passwords, [y/n]) must go above it.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# --- Oh My Zsh ---------------------------------------------------------------------------
export ZSH=$HOME/.oh-my-zsh
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git zsh-autosuggestions)
# zsh-syntax-highlighting must be the last plugin. Skipped if not cloned, so there is no error.
[[ -d $ZSH/custom/plugins/zsh-syntax-highlighting ]] && plugins+=(zsh-syntax-highlighting)
# The default suggestion color (fg=8) is nearly invisible on many terminal themes
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=244'
source $ZSH/oh-my-zsh.sh

# Prompt settings. Change them with `p10k configure` or by editing ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# --- Tools (each line does nothing if the tool is not installed) -------------------------
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$("$HOME/miniforge3/bin/conda" 'shell.bash' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "$HOME/miniforge3/etc/profile.d/conda.sh" ]; then
        . "$HOME/miniforge3/etc/profile.d/conda.sh"
    else
        export PATH="$HOME/miniforge3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

# Puts ~/.local/bin on the PATH (script written by the uv installer)
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
[ -d "$HOME/.cargo/bin" ] && export PATH="$HOME/.cargo/bin:$PATH"
# Vite+ (https://viteplus.dev)
[ -f "$HOME/.config/vite-plus/env" ] && . "$HOME/.config/vite-plus/env"
[ -d "$HOME/.opencode/bin" ] && export PATH="$HOME/.opencode/bin:$PATH"

# Machine-specific settings. The file lives in ~, outside this repo, so it is never committed.
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
