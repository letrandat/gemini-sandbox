# Proposal: LazyVim Sandbox Environment

## Context
The user requires a robust, self-contained coding environment ("sandbox") for the Gemini CLI. This environment must be headless-capable but user-friendly for interactive terminal sessions. It focuses on a "Full DevOps" toolset, pre-configured Neovim (LazyVim), and broad language support (Python, JS/TS, Go, Lua).

## Goals
1.  **Create a Dockerfile** based on Ubuntu that provides a complete development environment.
2.  **Pre-install Core Tools:** Neovim, Lazygit, Ripgrep, Fd, Fzf, Jq, GCC, Python3-dev.
3.  **Bake-in LSPs:** Python (Pyright), TypeScript (TS-Server), Go (Gopls), Lua (Lua-LS) to ensure instant "Go to Definition" capabilities without runtime downloads.
4.  **Enhance Shell:** Configure Zsh + Oh-My-Zsh for a superior interactive experience.
5.  **Support Custom Config:** Allow injecting a custom Neovim configuration repository via build arguments.

## Impact
- **Agent Efficiency:** The agent will have access to powerful text processing tools (`rg`, `jq`) out of the box.
- **User Experience:** The user can attach to the container and find a familiar, high-performance editor (LazyVim) ready to use.
- **Reliability:** Pre-installing LSPs removes runtime fragility and dependency on internet access during editing sessions.

## Risks
- **Image Size:** The "Full DevOps" approach + baked-in LSPs will result in a larger image (likely >1GB). This is an accepted trade-off for functionality.
- **Version Drift:** Baked-in tools need periodic rebuilding to stay current.

## Plan
1.  Define `Dockerfile.sandbox`.
2.  Implement multi-stage logic if needed (though a single dense layer is acceptable for this use case).
3.  Verify the build locally.
