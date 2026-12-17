# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
  . /etc/bashrc
fi

# My Envs and PATH (GOPATH, PNPM, ANDROID HOME, FLUTTER and etc)
if [ -d "$HOME/.bashrc.d" ]; then
  for __f in "$HOME"/.bashrc.d/*.sh; do
    [ -r "$__f" ] && . "$__f"
  done
  unset __f
fi

# Stop here unless the shell is interactive
case $- in
  *i*) ;;
  *) return ;;
esac

# Bash aliases
alias vim="nvim"
alias docker="podman"

# Keybinds
bind -x '"\C-f": ~/.local/scripts/tsesh'
bind -x '"\C-g": ~/.local/scripts/gtr'

# Runs if starship if exists
if command -v starship >/dev/null; then
  eval "$(starship init bash)"
fi
