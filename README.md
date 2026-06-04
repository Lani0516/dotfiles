# dotfiles (~/.config)

Personal config for **fish**, **tmux**, and **neovim (NvChad)**. Works on **macOS**, **Linux**, and **Windows (via WSL)**.

繁體中文版： [README.zh-TW.md](./README.zh-TW.md)

> **Windows note:** fish and tmux are Unix-only. On Windows, run everything inside [WSL2](https://learn.microsoft.com/windows/wsl/install) (`wsl --install`, then use a Linux distro like Ubuntu). Once inside WSL, follow the **Linux** steps.

## 1. Install tools

Tools needed: `fish starship neovim tmux eza bat fzf ripgrep fd git`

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

### macOS — [Homebrew](https://brew.sh)

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install fish starship neovim tmux eza bat fzf ripgrep fd git
```

### Linux

**Debian / Ubuntu** (`apt`):

```sh
sudo apt update
sudo apt install -y fish neovim tmux bat fzf ripgrep fd-find git
# starship + eza not in older apt repos — install via script / cargo:
curl -sS https://starship.rs/install.sh | sh
# eza: see https://github.com/eza-community/eza/blob/main/INSTALL.md
```

> On Debian/Ubuntu `bat` is `batcat` and `fd` is `fdfind`. Add aliases:
>
> ```fish
> alias bat=batcat
> alias fd=fdfind
> ```

**Fedora** (`dnf`):

```sh
sudo dnf install -y fish starship neovim tmux eza bat fzf ripgrep fd-find git
```

**Arch** (`pacman`):

```sh
sudo pacman -S --needed fish starship neovim tmux eza bat fzf ripgrep fd git
```

**Any Linux** — [Homebrew on Linux](https://docs.brew.sh/Homebrew-on-Linux) also works (same `brew install` line as macOS).

## 2. Clone this repo

The config lives in `~/.config` on macOS/Linux (this is `$XDG_CONFIG_HOME`, default `~/.config`).

```sh
git clone https://github.com/Lani0516/dotfiles.git ~/.config
```

(If `~/.config` already exists, back it up first.)

## 3. Fish

Set fish as default shell (macOS/Linux):

```sh
echo (which fish) | sudo tee -a /etc/shells
chsh -s (which fish)
```

> If `chsh` is unavailable (some minimal/WSL setups), launch `fish` from your existing shell's rc file, or use your terminal's "startup command" setting.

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

> **Cross-platform nvim:** Mason builds some LSP/tools from source — needs a C compiler (`gcc`/`clang`), `make`, and Node. Install build tools via your package manager if `:MasonInstallAll` fails.

## Notes

Ignored (not in repo): secrets (`gh/`), agent tooling state (`.omc/`, `caveman/`, `kilo/`, `opencode/`), `node_modules/`. See `.gitignore`.
