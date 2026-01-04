# Base: Ubuntu 24.04
FROM ubuntu:24.04

# Prevent interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# 1. System Updates & Core "DevOps" Toolchain
# We group installs to minimize layers, but separate logical blocks for readability.
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    wget \
    git \
    unzip \
    tar \
    gzip \
    software-properties-common \
    locales \
    sudo \
    # Python
    python3 \
    python3-pip \
    python3-venv \
    python3-dev \
    # Search Tools (Critical for LazyVim)
    ripgrep \
    fd-find \
    # Utilities
    jq \
    fzf \
    # Shell
    zsh \
    && rm -rf /var/lib/apt/lists/*

# Fix locales (Zsh/Nvim can be picky)
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

# 2. Neovim (Latest Stable)
# Ubuntu repos often lag. We use the official appimage or tarball.
# Using tarball for reliable installation to /usr/local
RUN curl -Lo nvim-linux-x86_64.tar.gz https://github.com/neovim/neovim/releases/download/stable/nvim-linux-x86_64.tar.gz && \
    tar -xzf nvim-linux-x86_64.tar.gz -C /usr/local --strip-components=1 && \
    rm nvim-linux-x86_64.tar.gz

# 3. Lazygit
RUN LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": "v\K[^"`]*') && \
    curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz" && \
    tar xf lazygit.tar.gz lazygit && \
    install lazygit /usr/local/bin && \
    rm lazygit.tar.gz lazygit

# 4. Language Runtimes & LSPs ("Golden Path")

# --- Node.js & TypeScript ---
# Install Node.js (Current LTS)
RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash - && \
    apt-get install -y nodejs && \
    npm install -g \
    neovim \
    typescript \
    typescript-language-server \
    vscode-langservers-extracted \
    prettier

# --- Python ---
# Install tooling. We use pip with break-system-packages because this is a container.
RUN pip3 install --break-system-packages \
    pynvim \
    pyright \
    ruff \
    black

# --- Go ---
RUN curl -Lo go.tar.gz "https://go.dev/dl/$(curl -s https://go.dev/VERSION?m=text | head -n 1).linux-amd64.tar.gz" && \
    tar -C /usr/local -xzf go.tar.gz && \
    rm go.tar.gz
ENV PATH=$PATH:/usr/local/go/bin
# Install Gopls
RUN go install golang.org/x/tools/gopls@latest
ENV PATH=$PATH:/root/go/bin

# --- Lua ---
# Install Lua Language Server
RUN mkdir -p /opt/lua-language-server && \
    LUA_LS_VERSION=$(curl -s https://api.github.com/repos/LuaLS/lua-language-server/releases/latest | grep -Po '"tag_name": "\K[^"`]*') && \
    curl -Lo lua-ls.tar.gz "https://github.com/LuaLS/lua-language-server/releases/download/${LUA_LS_VERSION}/lua-language-server-${LUA_LS_VERSION}-linux-x64.tar.gz" && \
    tar -xzf lua-ls.tar.gz -C /opt/lua-language-server && \
    ln -s /opt/lua-language-server/bin/lua-language-server /usr/local/bin/lua-language-server && \
    rm lua-ls.tar.gz

# 5. Shell & Configuration (Zsh + Oh-My-Zsh)
# Install Oh-My-Zsh for root
RUN sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

# 6. Neovim Configuration (LazyVim)
# Default to LazyVim Starter, but allow build-arg override
ARG NVIM_CONFIG_URL=https://github.com/LazyVim/starter
RUN git clone ${NVIM_CONFIG_URL} ~/.config/nvim && \
    rm -rf ~/.config/nvim/.git

# 7. Finalize
WORKDIR /root
SHELL ["/bin/zsh", "-c"]
CMD ["/bin/zsh"]
