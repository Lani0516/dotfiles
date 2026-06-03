# dotfiles (~/.config)

Personal config for **fish**, **tmux**, and **neovim (NvChad)** on macOS.

繁體中文版： [README.zh-TW.md](./README.zh-TW.md)

## 1. Install tools

Requires [Homebrew](https://brew.sh) first:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Then install everything:

```sh
brew install fish starship neovim tmux eza bat fzf ripgrep fd git
```

| Tool | Purpose |
|------|---------|
| fish | shell |
| starship | prompt |
| neovim | editor (NvChad) |
| tmux | terminal multiplexer |
| eza | `ls` replacement (`ll` alias) |
| bat | `cat` with syntax highlight (fzf preview) |
| fzf | fuzzy finder |
| ripgrep / fd | search backends for nvim/fzf |

Optional (referenced in `config.fish`): `go`, `bun`, conda, OrbStack, LM Studio.

## 2. Clone this repo

```sh
git clone <repo-url> ~/.config
```

(If `~/.config` already exists, back it up first.)

## 3. Fish

Set fish as default shell:

```sh
echo (which fish) | sudo tee -a /etc/shells
chsh -s (which fish)
```

Install [fisher](https://github.com/jorgebucaran/fisher) (plugin manager) + plugins from `fish_plugins`:

```fish
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
fisher update
```

Plugins: fisher, z, sponge, autopair, fzf.fish, nvm.fish.

Install Node via the `nvm.fish` plugin:

```fish
nvm install lts
nvm use lts
set --universal nvm_default_version lts
```

## 4. tmux

Install [tpm](https://github.com/tmux-plugins/tpm) (plugin manager):

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Start tmux, then press `prefix + I` to install plugins.

- **prefix** is remapped to `C-t` (not `C-b`)
- vi copy mode: `v` select, `y` yank, `C-v` rectangle
- splits: `"` horizontal, `%` vertical (keep cwd)
- theme: catppuccin macchiato

## 5. Neovim (NvChad)

Config is NvChad v2.5. First launch bootstraps lazy.nvim and downloads plugins:

```sh
nvim
```

Then inside nvim:

```
:Lazy sync
:MasonInstallAll
```

- leader = `<Space>`
- custom config in `nvim/lua/` (`chadrc.lua`, `mappings.lua`, `options.lua`, `configs/`)

## Notes

Ignored (not in repo): secrets (`gh/`), agent tooling state (`.omc/`, `caveman/`, `kilo/`, `opencode/`), `node_modules/`. See `.gitignore`.
