# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
  . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
  PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

export EDITOR=nvim
export VISUAL=nvim

alias vim="nvim"
alias docker="podman"

launch_tsesh() {
    ~/.local/scripts/tsesh
}

launch_gtr() {
    ~/.local/scripts/gtr
}

bind -x '"\C-f": launch_tsesh'
bind -x '"\C-g": launch_gtr'

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
  for rc in ~/.bashrc.d/*; do
    if [ -f "$rc" ]; then
      . "$rc"
    fi
  done
fi
unset rc

eval "$(starship init bash)"

# opencode
export PATH=/home/randybits/.opencode/bin:$PATH
