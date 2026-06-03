set fish_greeting ""

# ================================
# PATH
# ================================

fish_add_path /usr/local/bin
fish_add_path /usr/local/sbin
fish_add_path /opt/homebrew/bin
fish_add_path /opt/homebrew/sbin

alias ll "eza -l -g --icons"
alias lla "ll -a"

command -qv nvim && alias vim nvim

set -gx EDITOR nvim

# Fzf
set -g FZF_PREVIEW_FILE_CMD "bat --style=numbers --color=always --line-range :500"
set -g FZF_LEGACY_KEYBINDINGS 0

# NodeJS
set -gx PATH node_modules/.bin $PATH
nvm use default --silent 2>/dev/null; or true

# Go
set -g GOPATH $HOME/go
set -gx PATH $GOPATH/bin $PATH

# Theme 
starship init fish | source

# Created by `pipx` on 2025-03-06 02:57:18
set PATH $PATH /Users/lani/.local/bin

set -x LC_ALL en_US.UTF-8
set -x LC_CTYPE en_US.UTF-8

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /Users/lani/.lmstudio/bin
# End of LM Studio CLI section


# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :


# Added by Antigravity CLI installer
set -gx PATH "/Users/lani/.local/bin" $PATH

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
if test -f /opt/miniconda3/bin/conda
    eval /opt/miniconda3/bin/conda "shell.fish" "hook" $argv | source
else
    if test -f "/opt/miniconda3/etc/fish/conf.d/conda.fish"
        . "/opt/miniconda3/etc/fish/conf.d/conda.fish"
    else
        set -x PATH "/opt/miniconda3/bin" $PATH
    end
end
# <<< conda initialize <<<

