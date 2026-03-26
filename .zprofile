
eval "$(/opt/homebrew/bin/brew shellenv)"

eval "$(starship init zsh)"

export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion

export PATH=~/.composer/vendor/bin:$PATH
export PATH="/Applications/Sublime Text.app/Contents/SharedSupport/bin:$PATH"
export PATH="${HOME}/.pyenv/shims:${PATH}"
export PATH=~/Jottacloud/Scripts:$PATH
export PATH=~/.composer/vendor/bin/statamic:$PATH

export BAT_THEME="Catppuccin Frappe"

export EDITOR="subl -w"
export VISUAL="subl -w"

# Github All Access Token
source ~/.github_packages_token

# alias g="lazygit --use-config-file='/Users/rafr/Library/Application Support/lazygit/config.yml,rosewater.yml'"
alias g="lazygit"
alias ..="cd .."
alias ...="cd ../.."
alias l="eza --hyperlink -1l --icons=always --no-permissions --no-user --header --git --group-directories-first"
alias la="eza --hyperlink -1la --icons=always --no-permissions --no-user --header --git --group-directories-first"
alias ll="eza --hyperlink -T --icons=always --no-permissions --no-user --header --git --group-directories-first"
alias f="fzf --style full --preview 'bat --style=numbers --color=always {}' --bind 'focus:transform-header:file --brief {}' | xargs -n 1 code"
alias sail="[ -f sail ] && sh sail || sh vendor/bin/sail"
alias s="subl"
alias forklift="open -a ForkLift"

compare-branches() {
  FILE="$1"
  OUT="$2"
  shift 2
  mkdir -p "$OUT"

  for b in "$@"; do
    git show "$b:$FILE" > "$OUT/$b--$(basename "$FILE")" 2>/dev/null \
      || echo "missing in $b" > "$OUT/$b--$(basename "$FILE")"
  done
}

function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(cat "$tmp" 2>/dev/null)" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    cd "$cwd"
  fi
  rm -f "$tmp"
}
