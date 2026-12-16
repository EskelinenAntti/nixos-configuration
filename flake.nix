{
  description = "NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    neovim-configuration = {
      url = "github:EskelinenAntti/neovim-configuration";
      flake = false;
    };

    rex = {
      url = "https://pkgs.superlogical.com/rex/nix/preview.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ nixpkgs, ... }:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [ ./configuration.nix ];
      };

      formatter = nixpkgs.lib.genAttrs nixpkgs.lib.systems.flakeExposed (
        system:
        nixpkgs.legacyPackages.${system}.nixfmt-tree.override {
          settings.global.excludes = [ "hardware-configuration.nix" ];
        }
      );
    };
}
