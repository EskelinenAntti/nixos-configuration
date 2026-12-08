{ pkgs, ... }:

{
  users.users.antti.packages =
    (with pkgs; [
      neovim
      chezmoi
      git
      gh
      lazygit
      nodejs
      go
      cargo
      rustc
      gcc
      zoxide
      starship
      ripgrep
      fd
      shellcheck
      stylua
      lua-language-server
      gopls
      ruby-lsp
      bash-language-server
      prettier
      pyright
      typescript-language-server
      vscode-langservers-extracted
      yaml-language-server
      tailwindcss-language-server
      metals
      clang-tools
    ])
    ++ (with pkgs.unstable; [
      claude-code
      codex
    ]);
}
