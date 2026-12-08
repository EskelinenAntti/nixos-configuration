{ inputs, pkgs, ... }:

{
  home.packages =
    (with pkgs; [
      neovim
      lazygit
      nodejs
      go
      cargo
      rustc
      gcc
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

  home.sessionVariables.EDITOR = "nvim";

  home.file.".claude/CLAUDE.md".source = ./claude/CLAUDE.md;

  xdg.configFile."nvim".source = inputs.neovim-configuration;

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "Antti Eskelinen";
        email = "antti.eskelinen.dev@gmail.com";
      };
      fetch.prune = true;
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      rebase = {
        autoStash = true;
        updateRefs = true;
      };
      rerere.enabled = true;
      url."ssh://git@github.com/".insteadOf = "https://github.com/";
    };
    includes = [ { path = "~/.config/git/local"; } ];
  };

  programs.gh = {
    enable = true;
    settings.git_protocol = "ssh";
    gitCredentialHelper.enable = false;
  };

  programs.zsh = {
    enable = true;
    autocd = true;
    defaultKeymap = "viins";
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      size = 50000;
      save = 50000;
      share = true;
      ignoreAllDups = true;
      ignoreSpace = true;
    };
    setOptions = [ "INTERACTIVE_COMMENTS" ];
    initContent = ''
      zstyle ':completion:*' menu select
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
      KEYTIMEOUT=1
    '';
  };

  programs.zoxide = {
    enable = true;
    options = [
      "--cmd"
      "cd"
    ];
  };

  programs.starship.enable = true;

  home.stateVersion = "26.05";
}
