{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  inputs.nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
  inputs.home-manager.url = "github:nix-community/home-manager/release-26.05";
  inputs.home-manager.inputs.nixpkgs.follows = "nixpkgs";
  inputs.rex.url = "https://pkgs.superlogical.com/rex/nix/preview.tar.gz";
  inputs.neovim-configuration = {
    url = "github:EskelinenAntti/neovim-configuration";
    flake = false;
  };
  inputs.zsh-prompt = {
    url = "github:EskelinenAntti/zsh-prompt";
    flake = false;
  };

  outputs = { nixpkgs, nixpkgs-unstable, rex, home-manager, neovim-configuration, zsh-prompt, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        home-manager.nixosModules.default
        ({ pkgs, ... }: {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = {
            inherit neovim-configuration zsh-prompt;
            pkgsUnstable = import nixpkgs-unstable {
              system = pkgs.stdenv.hostPlatform.system;
              config.allowUnfree = pkgs.config.allowUnfree;
            };
          };

          home-manager.users.antti = {
            imports = [
              rex.homeManagerModules.default
              ./home.nix
            ];
          };
        })
      ];
    };
  };
}
