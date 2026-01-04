# Spec: LazyVim Sandbox Docker Image

## 1. Base Image & System
- **Base:** `ubuntu:24.04` (Noble Numbat)
- **User:** `root` (Simplify permission management within the sandbox)
- **Shell:** `zsh` set as default, with Oh-My-Zsh pre-installed.

## 2. Core Toolchain ("Full DevOps")
The following must be installed via `apt` or direct binary download:
- **Build:** `build-essential` (gcc, make), `python3-dev`
- **Network:** `curl`, `wget`, `git`
- **Utilities:** `unzip`, `tar`, `gzip`, `jq`, `fzf`
- **Search:** `ripgrep` (rg), `fd-find` (fd) - *Critical for LazyVim telescope/snacks*

## 3. Editor & UI
- **Neovim:** Latest stable (v0.10+) installed via PPA or direct GitHub release (since Ubuntu repos can be stale).
- **Lazygit:** Latest binary release installed to `/usr/local/bin`.
- **Configuration:**
    - Clone `https://github.com/LazyVim/starter` to `~/.config/nvim` by default.
    - *Extension:* Allow overriding the repo URL via `NVIM_CONFIG_URL` build arg.

## 4. Language Runtimes & LSPs ("Golden Path")
Dependencies must be globally installed and on `$PATH` so Neovim detects them automatically.

### Python
- **Runtime:** `python3`, `pip`
- **LSP:** `pyright` (via npm or pip)
- **Tools:** `pynvim` (client), `ruff` (linter/formatter)

### JavaScript / TypeScript
- **Runtime:** `nodejs` (latest LTS), `npm`
- **LSP:** `typescript-language-server` (`ts-server`), `vscode-langservers-extracted` (ESLint, HTML, CSS, JSON)
- **Tools:** `neovim` (npm package)

### Go
- **Runtime:** `go` (latest stable)
- **LSP:** `gopls`

### Lua
- **LSP:** `lua-language-server` (install via package manager or release binary)

## 5. Verification
The image build must verify:
1.  `nvim --version` returns >= 0.10.0
2.  `lazygit --version` succeeds.
3.  `pyright --version`, `gopls version`, `lua-language-server --version` succeed.
