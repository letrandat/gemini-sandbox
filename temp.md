 6. The "Headless" Definition
 me: will occationally use nvim to edit a file and view changes, i need lazygit installed too

  7. Language Focus (for baking in LSPs)
  To make the "Golden Path" work, I need to know which languages to pre-install. "Full DevOps" suggests a broad range, but we should prioritize.
   * Select top 3-4:
       * [x] Python (Pyright/Ruff)
       * [x] TypeScript/JS (vtsls/ESLint)
       * [x] Go (gopls)
       * [x] Lua (Required for LazyVim config itself)
8. Dotfiles & Configuration Injection
  LazyVim is great, but vanilla LazyVim is... vanilla.
   * B) Your Dotfiles: Do you have a git repo with your specific nvim config? I can git clone it during the build.

  9. Shell Experience
  Since this is "for me" (the agent) as well as you:
   * B) Zsh + Oh-My-Zsh: Better interactive experience for you if you attach, but slightly heavier.
