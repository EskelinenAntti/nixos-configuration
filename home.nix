{ pkgs, neovim-configuration, ... }:

{
  home = {
    stateVersion = "26.05";
    sessionVariables = {
      EDITOR = "nvim";
    };
  };

  services.rex.enable = true;
  services.rex.tailscale.enable = true;
  programs.rex.sshGuard = false;

  programs.codex.enable = true;
  programs.gh.enable = true;

  programs.neovim = {
    enable = true;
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
    source = neovim-configuration;
    recursive = true;
  };

  programs.git = {
    enable = true;
  
    settings = {
      user = {
        name = "Antti Eskelinen";
        email = "antti.eskelinen.dev@gmail.com";
      };

      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
    };
  };
}
