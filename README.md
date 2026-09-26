# 🛠️ My Dotfiles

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