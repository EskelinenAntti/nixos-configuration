{
  inputs,
  pkgs,
  pkgsUnstable,
  ...
}:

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
    package = pkgsUnstable.codex;
  };
  programs.claude-code = {
    enable = true;
    package = pkgsUnstable.claude-code;
  };
}
