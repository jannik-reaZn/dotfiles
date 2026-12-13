#!/usr/bin/env bash
# Restyles the tokyo-night-tmux status line with angled blocks like the Neovim statusline (lualine).
# Runs from tmux.conf after the plugin has set its formats, then replaces or edits them.

# Nerd Font glyphs
R=$''             # block edge pointing right
L=$''             # block edge pointing left
L_THIN=$''        # thin separator pointing left
ICON_TERM=$''
ICON_SSH=$'\U000f08c0'
ICON_ZOOM=$'\U000f0293'
ICON_SESSION=$'\U000f018d'
ICON_FOLDER=$''

# Tokyo Night "night" colors
BG="#1A1B26"            # status line background
SEG="#2A2F41"           # block background, same as the plugin's date/time block
NUM_BG="#3b4261"        # window number block of inactive windows
ACCENT="#7aa2f7"        # session block, number block of the active window
PREFIX_COLOR="#f7768e"  # session block while the prefix key is pressed
FG="#a9b1d6"; MUTED="#7982a9"; BRIGHT="#c0caf5"; DARK="#15161e"

get() { tmux show -gv "$1"; }

# --- Windows: [ icon name ][ number ] -------------------------------------------------------
# The active window has a bright name and a blue number block. Zoomed windows get an icon.
icon="#{?#{==:#{pane_current_command},ssh},${ICON_SSH},${ICON_TERM}}"
zoom="#{?window_zoomed_flag, ${ICON_ZOOM},}"
tmux set -g window-status-format \
  "#[fg=${SEG},bg=${BG},nobold]${L}#[fg=${MUTED},bg=${SEG}] ${icon} #W${zoom} #[fg=${FG},bg=${NUM_BG}] #I #[fg=${NUM_BG},bg=${BG}]${R}"
tmux set -g window-status-current-format \
  "#[fg=${SEG},bg=${BG},nobold]${L}#[fg=${BRIGHT},bg=${SEG},bold] ${icon} #W${zoom} #[fg=${DARK},bg=${ACCENT}] #I #[fg=${ACCENT},bg=${BG},nobold]${R}"
tmux set -g window-status-separator " "

# --- Session: [ icon ][ name ] --------------------------------------------------------------
# The icon block turns red while the prefix key is pressed.
# Only one attribute per #[...] inside #{?...}: a comma would end the branch of the condition.
tmux set -g status-left \
  "#[fg=${DARK},bold]#{?client_prefix,#[bg=${PREFIX_COLOR}],#[bg=${ACCENT}]} ${ICON_SESSION} #{?client_prefix,#[fg=${PREFIX_COLOR}],#[fg=${ACCENT}]}#[bg=${SEG}]${R}#[fg=${FG},bg=${SEG},nobold] #S #[fg=${SEG},bg=${BG}]${R} "

# --- Path: replace the plugin's widget (which prints a "░" block before the folder icon) -----
# with the icon and the path, $HOME shortened to ~.
right="$(get status-right)"
path_widget='#('"$(dirname "$0")"'/plugins/tokyo-night-tmux/src/path-widget.sh #{q:pane_current_path})'
if [[ "$right" == *"$path_widget"* && "$(get @tokyo-night-tmux_show_path)" == 1 ]]; then
  path="#[fg=blue,bg=default]${ICON_FOLDER} #[fg=${FG},bg=default]#{s|${HOME}|~|:pane_current_path} "
  tmux set -g status-right "${right/"$path_widget"/$path}"
fi

# --- Date/time: add a left edge, and use the thin separator between date and time ----------
# (the plugin separates them with "❬"). The widget is the last item of status-right.
right="$(get status-right)"
datetime="#($(dirname "$0")/plugins/tokyo-night-tmux/src/datetime-widget.sh | sed 's/❬/${L_THIN}/')"
case "$right" in
  *datetime-widget.sh\))
    tmux set -g status-right "${right%\#(*datetime-widget.sh\)}#[fg=${SEG},bg=${BG}]${L}${datetime}"
    ;;
esac
