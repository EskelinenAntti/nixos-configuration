{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rex.url = "https://pkgs.superlogical.com/rex/nix/preview.tar.gz";

    neovim-configuration = {
      url = "github:EskelinenAntti/neovim-configuration";
      flake = false;
    };
    zsh-prompt = {
      url = "github:EskelinenAntti/zsh-prompt";
      flake = false;
    };
  };

  outputs =
    inputs@{ nixpkgs, ... }:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [ ./configuration.nix ];
      };

      # `nix fmt` formats the hand-written files (not hardware-configuration.nix).
      formatter.x86_64-linux =
        let
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
        in
        pkgs.writeShellApplication {
          name = "fmt";
          runtimeInputs = [ pkgs.nixfmt ];
          text = "nixfmt flake.nix configuration.nix home/*.nix";
        };
    };
}
