typeset -U path cdpath fpath manpath

export ZSH="$HOME/.oh-my-zsh"
export ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh"

ZSH_THEME="random"
ZSH_THEME_RANDOM_CANDIDATES=( \
        "arrow" "cloud" "dpoggi" "flazz" "gentoo" "half-life" \
        "imajes" "jreese" "kolo" "lambda" "mgutz" "nanotech" \
        "obraun" "skaro" "tonotdo" "wedisagree" \
        "zhann" )

# good ones:
# lambda zhann 

plugins=(
  zsh-autosuggestions
)

ZSH_AUTOSUGGEST_STRATEGY=(history)

# Clear NixOS /etc/zshrc default prompt before Oh My Zsh loads its theme
prompt off 2>/dev/null || true

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
fi

# History options should be set in .zshrc and after oh-my-zsh sourcing.
HISTSIZE=10000
SAVEHIST=10000
HISTFILE="$HOME/.zsh_history"
[[ -d "${HISTFILE:h}" ]] || mkdir -p "${HISTFILE:h}"

set_opts=(
  HIST_FCNTL_LOCK HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY
  NO_APPEND_HISTORY NO_EXTENDED_HISTORY NO_HIST_EXPIRE_DUPS_FIRST
  NO_HIST_FIND_NO_DUPS NO_HIST_IGNORE_ALL_DUPS NO_HIST_SAVE_NO_DUPS
)
for opt in "${set_opts[@]}"; do
  setopt "$opt"
done
unset opt set_opts

# Import colorscheme from 'wal' asynchronously
if [[ -r "$HOME/.cache/wal/sequences" ]]; then
  (cat "$HOME/.cache/wal/sequences" &)
fi
