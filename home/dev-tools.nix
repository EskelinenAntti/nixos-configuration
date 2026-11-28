{ inputs, pkgs, ... }:

{
  imports = [ inputs.rex.homeManagerModules.default ];

  home.packages = [ pkgs.nodejs ];

  services.rex = {
    enable = true;
    tailscale.enable = true;
  };
  programs.rex.sshGuard = false;

  programs.codex = {
    enable = true;
    package = pkgs.unstable.codex;
  };
  programs.claude-code = {
    enable = true;
    package = pkgs.unstable.claude-code;
  };
}
