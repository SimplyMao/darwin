{ my, pkgs, ... }:
{
  imports = [
    my.zsh
    my.tools
  ];

  system.primaryUser = "mao";
  # knownUsers lets nix-darwin set the login shell; the uid is per machine (fleet/)
  users.knownUsers = [ "mao" ];
  users.users.mao = {
    home = "/Users/mao";
    shell = pkgs.zsh;
  };
  # also keeps /etc/shells managed, so chsh and Terminal accept the shell
  environment.shells = [ pkgs.zsh ];

  security.pam.services.sudo_local.touchIdAuth = true;
  security.sudo.extraConfig = ''
    Defaults pwfeedback
  '';
}
