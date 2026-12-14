PS1="%n@%m %1~ %# "
export XDG_CONFIG_HOME="$HOME/.dotfiles"

eval "$(/opt/homebrew/bin/brew shellenv)"

eval "$(starship init zsh)"

# DIRENV SETTINGS
export DIRENV_LOG_FORMAT=-
eval "$(direnv hook zsh)"

export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion

export PATH=~/.composer/vendor/bin:$PATH
export PATH="/Applications/Sublime Text.app/Contents/SharedSupport/bin:$PATH"
export PATH="${HOME}/.pyenv/shims:${PATH}"
export PATH=~/Jottacloud/Scripts:$PATH
export PATH=~/.composer/vendor/bin/statamic:$PATH
export PATH="$HOME/.local/bin:$PATH"

export BAT_THEME="Catppuccin Frappe"

export EDITOR="micro"
export VISUAL="micro"

# Set the default pager to less with specific options for Tailspin.
export TAILSPIN_PAGER="less -R +G [FILE]"
alias t="tspin"

# Unbind whatever thing is fucking with my @-sign
bindkey "^[\'" self-insert

# Github All Access Token
source ~/.github_packages_token
export COMPOSER_AUTH="{\"github-oauth\":{\"github.com\":\"$GITHUB_PACKAGES_TOKEN\"}}"

# alias g="lazygit --use-config-file='$HOME/Library/Application Support/lazygit/config.yml,rosewater.yml'"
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
alias pi="pnpm i"
alias pb="pnpm run build"
alias ni="npm i"
alias nb="npm run build"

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



# Laravel logging
log() {
  # Walk up directory tree looking for artisan file
  local dir="$PWD"
  while [[ "$dir" != "/" ]]; do
    if [[ -f "$dir/artisan" ]]; then
      local log_dir="$dir/storage/logs"
      if [[ -d "$log_dir" ]]; then
        # Find the most recently modified .log file
        local latest_log
        latest_log=$(ls -t "$log_dir"/*.log 2>/dev/null | head -1)
        if [[ -n "$latest_log" ]]; then
          echo "📄 $latest_log"
          tspin "$latest_log"
          return
        else
          echo "No .log files found in $log_dir" >&2
          return 1
        fi
      else
        echo "Found artisan but no storage/logs directory at $dir" >&2
        return 1
      fi
    fi
    dir="$(dirname "$dir")"
  done

  echo "Not inside a Laravel project (no artisan file found)" >&2
  return 1
}




# Herd injected PHP configurations.
export HERD_PHP_85_INI_SCAN_DIR="$HOME/Library/Application Support/Herd/config/php/85/"

# Herd injected PHP binary.
export PATH="$HOME/Library/Application Support/Herd/bin/":$PATH

# Herd injected NVM configuration
export NVM_DIR="$HOME/Library/Application Support/Herd/config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm

[[ -f "/Applications/Herd.app/Contents/Resources/config/shell/zshrc.zsh" ]] && builtin source "/Applications/Herd.app/Contents/Resources/config/shell/zshrc.zsh"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$("$HOME/miniconda3/bin/conda" 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ]; then
        . "$HOME/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="$HOME/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

# Herd injected PHP 8.2 configuration.
export HERD_PHP_82_INI_SCAN_DIR="$HOME/Library/Application Support/Herd/config/php/82"


# Herd injected PHP 8.4 configuration.
export HERD_PHP_84_INI_SCAN_DIR="$HOME/Library/Application Support/Herd/config/php/84"


# Herd injected PHP 8.1 configuration.
export HERD_PHP_81_INI_SCAN_DIR="$HOME/Library/Application Support/Herd/config/php/81"


