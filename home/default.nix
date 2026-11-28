{
  imports = [
    ./shell.nix
    ./neovim.nix
    ./git.nix
    ./dev-tools.nix
  ];

  home.sessionVariables.EDITOR = "nvim";

  # Keep this at the version used for the initial installation.
  home.stateVersion = "26.05";
}
