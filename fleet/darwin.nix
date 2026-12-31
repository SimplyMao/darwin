{ my, ... }:
{
  imports = [ my.desktop ];

  networking.hostName = "darwin";
  users.users.mao.uid = 502;
  nixpkgs.hostPlatform = "aarch64-darwin";
  system.stateVersion = 6;
}
