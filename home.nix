{ config, pkgs, pkgsUnstable, neovim-configuration, zsh-prompt, ... }:

{
  home = {
    stateVersion = "26.05";
    packages = [ pkgs.nodejs ];
    sessionVariables = {
      EDITOR = "nvim";
    };
  };

  services.rex.enable = true;
  services.rex.tailscale.enable = true;
  programs.rex.sshGuard = false;

  programs.codex = {
    enable = true;
    package = pkgsUnstable.codex;
  };
  programs.claude-code = {
    enable = true;
    package = pkgsUnstable.claude-code;
  };
  programs.gh.enable = true;

  programs.zsh = {
    enable = true;
    enableCompletion = true;

    history = {
      path = "${config.home.homeDirectory}/.zsh_history";
      size = 100000;
      save = 100000;
      expireDuplicatesFirst = true;
      findNoDups = true;
      ignoreAllDups = true;
      ignoreDups = true;
      ignoreSpace = true;
      saveNoDups = true;
      append = true;
      share = false;
    };

    setOptions = [ "HIST_REDUCE_BLANKS" ];

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    plugins = [
      {
        name = "zsh-prompt";
        file = "zsh-prompt.zsh";
        src = zsh-prompt;
      }
    ];
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    defaultOptions = [ "--walker-skip .git,node_modules,target,build" ];
  };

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
