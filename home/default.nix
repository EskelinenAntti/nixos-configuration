{
  imports = [
    ./shell.nix
    ./neovim.nix
    ./git.nix
    ./dev-tools.nix
  ];

  home.sessionVariables.EDITOR = "nvim";

  home.stateVersion = "26.05";
}
