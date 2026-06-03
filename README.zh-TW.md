# dotfiles (~/.config)

macOS 上 **fish**、**tmux**、**neovim (NvChad)** 的個人設定檔。

English： [README.md](./README.md)

## 1. 安裝工具

先裝 [Homebrew](https://brew.sh)：

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

再一次裝齊：

```sh
brew install fish starship neovim tmux eza bat fzf ripgrep fd git
```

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

## 2. Clone 此 repo

```sh
git clone <repo-url> ~/.config
```

（若 `~/.config` 已存在，先備份。）

## 3. Fish

設 fish 為預設 shell：

```sh
echo (which fish) | sudo tee -a /etc/shells
chsh -s (which fish)
```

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

## 備註

不入 repo（已 ignore）：機密（`gh/`）、agent 工具狀態（`.omc/`、`caveman/`、`kilo/`、`opencode/`）、`node_modules/`。詳見 `.gitignore`。
