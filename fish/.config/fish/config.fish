if status is-interactive
    starship init fish | source
    
    alias vim='nvim'
    alias ls='eza --icons --group-directories-first'
    alias ll='eza -la --icons --group-directories-first --git'
    alias la='eza -la --icons --group-directories-first'
    alias tree='eza --tree --icons --level=3'
    alias cat='bat --paging=never'
    alias grep='grep --color=auto'
    alias diff='diff --color=auto'
    alias ip='ip -color=auto'
    alias cp 'cp -v'
    alias mv 'mv -v'
    alias rm 'rm -v'

    abbr -a gs 'git status'
    abbr -a ga 'git add'
    abbr -a gc 'git commit -m'
    abbr -a gp 'git push'
    abbr -a gl 'git log --oneline -10'
    abbr -a pacup 'sudo pacman -Syu'
    abbr -a pacin 'sudo pacman -S'
    abbr -a pacrm 'sudo pacman -Rns'
    abbr -a pacorph 'pacman -Qtdq'
    abbr -a sctl 'sudo systemctl'
    abbr -a jctl 'journalctl -xeu'
    abbr -a dots 'cd ~/dotfiles && git status'
end

if uwsm check may-start; then
    exec uwsm start hyprland.desktop
end

set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
set -gx BAT_THEME ansi
set -g fish_greeting

# Created by `pipx` on 2026-12-18 00:55:25
set PATH $PATH /home/gm/.local/bin
