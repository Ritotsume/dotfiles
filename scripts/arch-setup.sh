#!/usr/bin/env bash
# Pacotes base para esta config no Arch Linux (nativo ou WSL).

set -eu

sudo pacman -Syu --needed --noconfirm \
    base-devel \
    git \
    git-delta \
    zsh \
    zsh-autosuggestions \
    zsh-syntax-highlighting \
    tmux \
    neovim \
    python-pynvim \
    tree-sitter-cli \
    cmake \
    unzip \
    curl \
    fzf \
    ripgrep \
    fd \
    bat \
    htop \
    httpie \
    php \
    composer \
    nodejs \
    npm \
    deno \
    docker \
    docker-compose \
    docker-buildx

# Formatador usado pelo conform.nvim em JS/TS.
sudo npm install -g eslint_d

# Fora do WSL: apps gráficos e clipboard do X11.
if ! grep -qi microsoft /proc/version; then
    sudo pacman -S --needed --noconfirm \
        kitty \
        xclip \
        discord
fi

# Docker sem sudo (o pacote já cria o grupo docker). No WSL, requer systemd=true em /etc/wsl.conf.
sudo usermod -aG docker "$USER"
sudo systemctl enable --now docker.service

# Zsh como shell padrão.
if [ "$(getent passwd "$USER" | cut -d: -f7)" != "$(command -v zsh)" ]; then
    chsh -s "$(command -v zsh)"
fi

echo "Don't forget to copy over your .ssh and .gnupg directories!"
