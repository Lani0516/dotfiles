set fish_greeting ""

alias ll "exa -l -g --icons"
alias lla "ll -a"

command -qv nvim && alias vim nvim

set -gx EDITOR nvim

# Fzf
set -g FZF_PREVIEW_FILE_CMD "bat --style=numbers --color=always --line-range :500"
set -g FZF_LEGACY_KEYBINDINGS 0

# NodeJS
set -gx PATH node_modules/.bin $PATH

# Go
set -g GOPATH $HOME/go
set -gx PATH $GOPATH/bin $PATH

# Theme 
starship init fish | source

# Created by `pipx` on 2025-03-06 02:57:18
set PATH $PATH /Users/lani/.local/bin

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :

set -x LC_ALL en_US.UTF-8
set -x LC_CTYPE en_US.UTF-8

# Added by Antigravity
fish_add_path /Users/lani/.antigravity/antigravity/bin
