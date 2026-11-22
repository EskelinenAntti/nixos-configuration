{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  inputs.home-manager.url = "github:nix-community/home-manager/release-26.05";
  inputs.home-manager.inputs.nixpkgs.follows = "nixpkgs";
  inputs.codex.url = "github:openai/codex/rust-v0.167.1";
  inputs.rex.url = "https://pkgs.superlogical.com/rex/nix/preview.tar.gz";
  inputs.neovim-configuration = {
    url = "github:EskelinenAntti/neovim-configuration";
    flake = false;
  };
  inputs.zsh-prompt = {
    url = "github:EskelinenAntti/zsh-prompt";
    flake = false;
  };

  outputs = { nixpkgs, rex, home-manager, codex, neovim-configuration, zsh-prompt, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      modules = [
        ./configuration.nix
        home-manager.nixosModules.default
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = {
            inherit codex neovim-configuration zsh-prompt;
          };

          home-manager.users.antti = {
            imports = [
              rex.homeManagerModules.default
              ./home.nix
            ];
          };
        }
      ];
    };
  };
}
