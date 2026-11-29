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
