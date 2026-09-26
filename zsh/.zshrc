autoload -Uz compinit
compinit -u

export EDITOR='vim'

autoload -Uz bracketed-paste-magic
zle -N bracketed-paste bracketed-paste-magic

setopt AUTO_CD
setopt COMPLETE_IN_WORD
setopt EXTENDED_GLOB
setopt SHARE_HISTORY
setopt PROMPT_SUBST
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_FIND_NO_DUPS

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

if [[ "$OSTYPE" == "darwin"* ]]; then
    alias ls='ls -G'
    alias grep='grep --color=auto'
else
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
fi
alias ll='ls -la'

git_branch() {
    local branch=$(git symbolic-ref --short HEAD 2>/dev/null)
    [[ -n $branch ]] && echo " %F{141}[$branch]%f"
}

USER_COLOR="%(#.%F{196}.%F{green})"

PROMPT='%B${USER_COLOR}%n@%m%f %F{yellow}%~%f$(git_branch)
${USER_COLOR}%(#.#.$)%f '

_brew_prefix="$(brew --prefix 2>/dev/null)"
for _plugin_dir in \
    /opt/homebrew/share/zsh-autosuggestions \
    /usr/local/share/zsh-autosuggestions \
    "$_brew_prefix/share/zsh-autosuggestions" \
    /usr/share/zsh-autosuggestions \
    /usr/share/zsh/plugins/zsh-autosuggestions \
    /usr/share/zsh/site-functions
do
    if [ -f "$_plugin_dir/zsh-autosuggestions.zsh" ]; then
        source "$_plugin_dir/zsh-autosuggestions.zsh"
        ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=242'
        break
    fi
done
unset _plugin_dir

if command -v tmux >/dev/null 2>&1; then
    if [[ -z "$TMUX" && $- == *i* ]]; then
        if ! tmux ls >/dev/null 2>&1; then
            exec tmux new-session -A -s default
        elif tmux list-clients 2>/dev/null | grep -q .; then
            exec tmux new-session -s "s-$(date +%s)-$RANDOM"
        else
            exec tmux attach
        fi
    fi
fi

for _plugin_dir in \
    /opt/homebrew/share/zsh-syntax-highlighting \
    /usr/local/share/zsh-syntax-highlighting \
    "$_brew_prefix/share/zsh-syntax-highlighting" \
    /usr/share/zsh-syntax-highlighting \
    /usr/share/zsh/plugins/zsh-syntax-highlighting \
    /usr/share/zsh/site-functions
do
    if [ -f "$_plugin_dir/zsh-syntax-highlighting.zsh" ]; then
        source "$_plugin_dir/zsh-syntax-highlighting.zsh"
        ZSH_HIGHLIGHT_STYLES[command]='fg=cyan,bold'
        ZSH_HIGHLIGHT_STYLES[builtin]='fg=cyan,bold'
        ZSH_HIGHLIGHT_STYLES[alias]='fg=cyan,bold'
        ZSH_HIGHLIGHT_STYLES[precommand]='fg=#FF9104,bold'
        ZSH_HIGHLIGHT_STYLES[path]='fg=yellow,bold'
        ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red,bold'
        break
    fi
done
unset _plugin_dir
unset _brew_prefix

export PATH="$HOME/.local/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

copy-input() {
    print -rn -- "$BUFFER" | (command -v pbcopy >/dev/null && pbcopy) || (command -v wl-copy >/dev/null && wl-copy) || xclip -selection clipboard
    zle -M "line copied"
}
zle -N copy-input
bindkey '^[[1155~' copy-input