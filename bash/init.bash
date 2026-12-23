# in $HOME/.bashrc: source $HOME/.config/bash/init.bash

[ -n "${BASH_VERSION:-}" ] || return 0

case $- in
  *i*) ;;
  *) return 0 ;;
esac;

CUR_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

source "$CUR_DIR/colors.bash"
source "$CUR_DIR/accents.bash"
source "$CUR_DIR/git-prompt.sh"
unset CUR_DIR

toggle_git_dirty(){
    if [  -z $GIT_PS1_SHOWDIRTYSTATE ]; then
        export GIT_PS1_SHOWDIRTYSTATE=1
        printf "Git dirty state is shown."
    elif [ $GIT_PS1_SHOWDIRTYSTATE -eq 1 ]; then
        unset GIT_PS1_SHOWDIRTYSTATE
        printf "Git dirty state is hidden."
    fi
}

set_term_title() {
    local title="$*" tty=/dev/tty
    if [ -n "$TMUX" ]; then
        tty="$(tmux display-message -p '#{client_tty}')"
        [ -n "$tty" ] || return 1
    fi
    printf '\033]2;%s\033\\' "${title//[[:cntrl:]]/}" > "$tty"
}

# name the current tmux window; no argument goes back to automatic naming
set_tmux_title() {
    [ -n "$TMUX" ] || { echo "set_tmux_title: not inside tmux" >&2; return 1; }
    if [ $# -eq 0 ]; then
        tmux set-option -wu -t "$TMUX_PANE" automatic-rename
    else
        tmux rename-window -t "$TMUX_PANE" -- "$*"
    fi
}

refresh_tmux_ssh() { eval "$(tmux show-env -s SSH_AUTH_SOCK)"; }

PS1='${debian_chroot:+($debian_chroot)}\[${COLOR_ACCENT1}\]\u\[${COLOR_ACCENT2}\]@\[${COLOR_ACCENT3}\]\h:\[${COLOR_ACCENT6}\]\w\[${COLOR_ACCENT5}\]$(__git_ps1 " (%s)")\n\[${COLOR_ACCENT4}\] >\[${COLOR_RESET}\] '
PROMPT_COMMAND='echo'

TMUX_COMPLETION_PLUGIN=$HOME/.config/tmux/plugins/tmux-bash-completion/completions/tmux
if declare -F _comp_load >/dev/null; then
  _comp_load tmux             # bash-completion >= 2.12
elif declare -F __load_completion >/dev/null; then
  __load_completion tmux      # bash-completion < 2.12
fi
if ! complete -p tmux >/dev/null 2>&1 && [ -f "$TMUX_COMPLETION_PLUGIN" ]; then
  source "$TMUX_COMPLETION_PLUGIN"
fi
unset TMUX_COMPLETION_PLUGIN

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) export PATH="$HOME/.local/bin:$PATH" ;;
esac

export BASHRC="$HOME/.bashrc"
export VIMRC="$HOME/.vimrc"
export NVIMRC="$HOME/.config/nvim/init.lua"
export PIPX_USE_EMOJI=0
export MANPAGER="nvim +Man!"

alias nv="nvim"
alias bs="source $BASHRC"
alias rm="rm -i"
alias py="python"
alias ..="cd .."

if command -v fastfetch >/dev/null 2>&1; then
  fastfetch
fi
