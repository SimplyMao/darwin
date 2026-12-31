{ pkgs, apps, ... }:
{
  environment.systemPackages =
    (with apps; [
      git
      jj
      jjui
      nh
    ])
    ++ (with pkgs; [
      claude-code
      aria2
      yazi
      tack
    ]);
}
