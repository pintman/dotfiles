alias em='emacs -nw'

# switch between brew architectures
alias brew_arm='eval "$(/opt/homebrew/bin/brew shellenv)"'
alias brew_x86='eval "$(/usr/local/bin/brew shellenv)"'

alias python='python3'

alias pi="npx @earendil-works/pi-coding-agent"
alias lt="npx localtunnel"

alias utmctl="$HOME/data1/Applications/UTM.app/Contents/MacOS/utmctl"
alias stundenplan="$HOME/proj/dotfiles/claude/skills/stundenplan/scripts/stundenplan.py"

# fd is fdfind on debian
if ! command -v fd >/dev/null && command -v fdfind >/dev/null; then
    alias fd='fdfind'
fi

# bat is batcat on debian, bat on mac (brew)
if ! command -v bat >/dev/null && command -v batcat >/dev/null; then
    alias bat='batcat'
fi

# OpenSpec-Dashboard, alle 5s aktualisiert
alias openspec-dash='watch -c -n 5 "FORCE_COLOR=1 openspec view"'

# Briefings
alias pap-briefing='cd ~/proj/pap && claude /briefing'
alias pa-briefing='cd ~/oned/proj/pa && claude /briefing'
alias brettspiele-bochum='~/proj/dotfiles/claude/skills/brettspiele-bochum/scripts/suche.py'

# repo <name>: Repo aus repos.txt nach ~/proj klonen (falls nötig) und hineinwechseln.
# _repo_list gibt "<name> <url>" aus; mehrfach vorkommende Namen als <owner>-<name>.
_repo_list() {
    awk '{ sub(/\r$/, "") }
         !NF || /^#/ { next }
         { n = split($1, p, /[\/:]/); name = p[n]; sub(/\.git$/, "", name)
           urls[++c] = $1; names[c] = name; owners[c] = p[n-1]; count[name]++ }
         END { for (i = 1; i <= c; i++)
                   print (count[names[i]] > 1 ? owners[i] "-" : "") names[i], urls[i] }' \
        "$HOME/oned/proj/repos.txt"
}

repo() {
    if [ -z "$1" ]; then
        _repo_list | cut -d' ' -f1 | sort -f
        return
    fi
    local url dir="$HOME/proj/$1"
    url="$(_repo_list | awk -v name="$1" '$1 == name { print $2; exit }')"
    if [ -z "$url" ]; then
        echo "repo: '$1' nicht in repos.txt gefunden" >&2
        return 1
    fi
    [ -d "$dir" ] || git clone "$url" "$dir" || return
    cd "$dir"
}

if [ -n "$ZSH_VERSION" ]; then
    command -v compdef >/dev/null || { autoload -Uz compinit && compinit; }
    _repo() { compadd -- $(_repo_list | cut -d' ' -f1); }
    compdef _repo repo
elif [ -n "$BASH_VERSION" ]; then
    _repo() { COMPREPLY=($(compgen -W "$(_repo_list | cut -d' ' -f1)" -- "$2")); }
    complete -F _repo repo
fi
