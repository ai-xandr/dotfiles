# 🛠️ My Dotfiles

## 🔧 Requirements

Core tools (all platforms): `zsh`, `alacritty`, `tmux`, `vim` (with clipboard support), `git`, and the **Hack** font.

zsh plugins: `zsh-autosuggestions`, `zsh-syntax-highlighting`.

Clipboard tool (used by tmux and the zsh `copy-input` widget):
- **macOS** — none, uses built-in `pbcopy`.
- **Linux (Wayland)** — `wl-copy` (package `wl-clipboard`).
- **Linux (X11)** — `xclip` or `xsel`.

Install with your package manager; package names vary by distro (e.g. Debian uses `vim-gtk3`, Arch `gvim`, Fedora `vim-X11`; the Hack font package also differs).

## ⚙️ Installation
```bash
git clone https://github.com/ai-xandr/dotfiles.git
cd dotfiles
chmod +x install.sh
./install.sh
```

## Preview
### 🦊 Firefox UI customization
![Firefox](./.screenshots/firefox-preview.png)

### 💻 Zsh + Alacritty + Tmux
![Zsh + Alacritty](./.screenshots/zsh-alacritty-preview.png)

## Technical Details

- **Zsh** — fast interactive shell with sensible defaults, prompt, autosuggestions and highlighting (`zsh/.zshrc`).
- **Alacritty** — terminal configuration and color scheme (`macos/alacritty.toml`, `linux/alacritty.toml`).
- **Vim** — minimal, ergonomic `.vimrc` for comfortable editing (`vim/.vimrc`).
- **Tmux** — lightweight session defaults tuned for clipboard and Alacritty (`tmux/.tmux.conf`).
- **Firefox** — small UI improvements via `userChrome.css` / `userContent.css` (manual enable required).

## 📂 Structure

```text
.
├── firefox
│   ├── img
│   │   └── dark-gradient-background.jpg
│   ├── userChrome.css
│   └── userContent.css
├── linux
│   └── alacritty.toml
├── macos
│   └── alacritty.toml
├── tmux
│   └── .tmux.conf
├── vim
│   └── .vimrc
├── zsh
│   └── .zshrc
├── .screenshots
│   ├── firefox-preview.png
│   └── zsh-alacritty-preview.png
├── install.sh
└── README.md
```