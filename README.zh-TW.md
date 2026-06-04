# dotfiles (~/.config)

**fish**、**tmux**、**neovim (NvChad)** 的個人設定檔。支援 **macOS**、**Linux**、**Windows（透過 WSL）**。

English： [README.md](./README.md)

> **Windows 注意：** fish 與 tmux 只能在 Unix 上跑。Windows 請全部在 [WSL2](https://learn.microsoft.com/windows/wsl/install) 裡操作（`wsl --install`，裝個 Linux 發行版如 Ubuntu）。進 WSL 後照 **Linux** 步驟做。

## 1. 安裝工具

需要的工具：`fish starship neovim tmux eza bat fzf ripgrep fd git`

| 工具 | 用途 |
|------|------|
| fish | shell |
| starship | 提示字元 prompt |
| neovim | 編輯器（NvChad） |
| tmux | 終端機分割工具 |
| eza | 取代 `ls`（`ll` 別名） |
| bat | 有語法高亮的 `cat`（fzf 預覽用） |
| fzf | 模糊搜尋 |
| ripgrep / fd | nvim/fzf 的搜尋後端 |

選用（`config.fish` 有引用）：`go`、`bun`、conda、OrbStack、LM Studio。

### macOS — [Homebrew](https://brew.sh)

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install fish starship neovim tmux eza bat fzf ripgrep fd git
```

### Linux

**Debian / Ubuntu**（`apt`）：

```sh
sudo apt update
sudo apt install -y fish neovim tmux bat fzf ripgrep fd-find git
# 舊版 apt 沒有 starship + eza，用腳本 / cargo 裝：
curl -sS https://starship.rs/install.sh | sh
# eza 安裝見 https://github.com/eza-community/eza/blob/main/INSTALL.md
```

> Debian/Ubuntu 上 `bat` 叫 `batcat`、`fd` 叫 `fdfind`，加 alias：
>
> ```fish
> alias bat=batcat
> alias fd=fdfind
> ```

**Fedora**（`dnf`）：

```sh
sudo dnf install -y fish starship neovim tmux eza bat fzf ripgrep fd-find git
```

**Arch**（`pacman`）：

```sh
sudo pacman -S --needed fish starship neovim tmux eza bat fzf ripgrep fd git
```

**任何 Linux** — 也可用 [Linux 版 Homebrew](https://docs.brew.sh/Homebrew-on-Linux)（`brew install` 那行跟 macOS 一樣）。

## 2. Clone 此 repo

設定檔放在 macOS/Linux 的 `~/.config`（即 `$XDG_CONFIG_HOME`，預設 `~/.config`）。

```sh
git clone https://github.com/Lani0516/dotfiles.git ~/.config
```

（若 `~/.config` 已存在，先備份。）

## 3. Fish

設 fish 為預設 shell（macOS/Linux）：

```sh
echo (which fish) | sudo tee -a /etc/shells
chsh -s (which fish)
```

> 若沒有 `chsh`（某些精簡 / WSL 環境），改在現有 shell 的 rc 檔裡啟動 `fish`，或用終端機的「啟動指令」設定。

裝 [fisher](https://github.com/jorgebucaran/fisher)（套件管理器）＋ `fish_plugins` 內的套件：

```fish
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
fisher update
```

套件：fisher、z、sponge、autopair、fzf.fish、nvm.fish。

用 `nvm.fish` 套件裝 Node：

```fish
nvm install lts
nvm use lts
set --universal nvm_default_version lts
```

## 4. tmux

裝 [tpm](https://github.com/tmux-plugins/tpm)（套件管理器）：

```sh
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

開 tmux，按 `prefix + I` 裝套件。

- **prefix** 改成 `C-t`（非 `C-b`）
- vi 複製模式：`v` 選取、`y` 複製、`C-v` 區塊選取
- 分割：`"` 水平、`%` 垂直（保留當前目錄）
- 主題：catppuccin macchiato

## 5. Neovim (NvChad)

設定為 NvChad v2.5。首次開啟會自動 bootstrap lazy.nvim 並下載套件：

```sh
nvim
```

進 nvim 後：

```
:Lazy sync
:MasonInstallAll
```

- leader = `<Space>`
- 自訂設定在 `nvim/lua/`（`chadrc.lua`、`mappings.lua`、`options.lua`、`configs/`）

> **跨平台 nvim：** Mason 有些 LSP/工具要從原始碼編譯，需要 C 編譯器（`gcc`/`clang`）、`make`、Node。若 `:MasonInstallAll` 失敗，用套件管理器補裝編譯工具。

## 備註

不入 repo（已 ignore）：機密（`gh/`）、agent 工具狀態（`.omc/`、`caveman/`、`kilo/`、`opencode/`）、`node_modules/`。詳見 `.gitignore`。
