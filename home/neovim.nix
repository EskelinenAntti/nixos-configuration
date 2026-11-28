{ pkgs, inputs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    sideloadInitLua = true;
    extraPackages = with pkgs; [
      bash-language-server
      clang-tools
      fd
      go
      gopls
      lua-language-server
      metals
      prettier
      pyright
      ripgrep
      ruby-lsp
      shellcheck
      stylua
      tailwindcss-language-server
      typescript-language-server
      vscode-langservers-extracted
      yaml-language-server
    ];
  };

  xdg.configFile."nvim" = {
    source = inputs.neovim-configuration;
    recursive = true;
  };
}
