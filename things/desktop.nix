{ my, pkgs, ... }:
{
  imports = [
    my.mao
    my.nix
    my.locale
    my.neovim
    my.helium
    my.homebrew
    my.macos-defaults
  ];

  environment.systemPackages = [
    pkgs.tailscale-gui
    pkgs.ghostty-bin
    pkgs.proton-pass
    pkgs.obsidian
    pkgs.discord
    pkgs.mpv
  ];
}
