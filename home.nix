{ inputs, pkgs, ... }:

{
  imports = [ inputs.rex.homeManagerModules.default ];

  home.packages = with pkgs; [
    nodejs
    go
  ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    sideloadInitLua = true;
    extraPackages = with pkgs; [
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
    ];
  };

  programs.lazygit.enable = true;
  programs.ripgrep.enable = true;
  programs.fd.enable = true;
  programs.fzf.enable = true;

  xdg.configFile."nvim".source = inputs.neovim-configuration;

  programs.claude-code = {
    enable = true;
    context = ./claude/CLAUDE.md;
  };

  programs.codex.enable = true;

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
      ignoreAllDups = true;
    };
    setOptions = [ "INTERACTIVE_COMMENTS" ];
    localVariables.KEYTIMEOUT = 1;
    initContent = ''
      zstyle ':completion:*' menu select
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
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

  programs.rex.sshGuard = false;

  services.rex = {
    enable = true;
    tailscale = {
      enable = true;
      hostname = "nixos";
    };
  };

  home.stateVersion = "26.05";
}
