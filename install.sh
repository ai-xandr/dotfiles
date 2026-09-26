#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"

case "$(uname)" in
    Darwin) ALACRITTY_SRC="macos/alacritty.toml" ;;
    Linux)  ALACRITTY_SRC="linux/alacritty.toml" ;;
    *) echo "Unsupported OS: $(uname)" >&2; exit 1 ;;
esac

install_link() {
    local src="$SCRIPT_DIR/$1"
    local dest="$2"
    [ -e "$src" ] || { echo "Missing source: $src" >&2; return 1; }
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
        echo "Already linked: $dest"
        return 0
    fi
    if [ -e "$dest" ] || [ -L "$dest" ]; then
        read -r -p "Overwrite $dest? (y/N): " reply
        [[ "$reply" =~ ^[Yy]$ ]] || { echo "Skipped: $dest"; return 0; }
        rm -rf "$dest"
    fi
    mkdir -p "$(dirname "$dest")"
    ln -s "$src" "$dest"
    echo "Linked: $dest -> $src"
}

install_link "zsh/.zshrc" "$HOME/.zshrc"
install_link "vim/.vimrc" "$HOME/.vimrc"
install_link "tmux/.tmux.conf" "$HOME/.tmux.conf"
install_link "$ALACRITTY_SRC" "$HOME/.config/alacritty/alacritty.toml"

TARGET_SHELL=$(command -v zsh || true)
if [ -n "$TARGET_SHELL" ] && [ "${SHELL:-}" != "$TARGET_SHELL" ] && [ -z "${SKIP_CHSH:-}" ]; then
    echo "Changing default shell to zsh..."
    chsh -s "$TARGET_SHELL" || echo "Could not change shell"
fi

echo "Dotfiles deployed. Restart your shell or run 'source ~/.zshrc'."