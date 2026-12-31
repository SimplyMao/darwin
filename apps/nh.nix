{ pkgs, wrap, ... }:
# Installed through things/tools.nix.
wrap {
  package = pkgs.nh;
  # an NH_FLAKE already in the environment wins, so `NH_FLAKE=~/other nh darwin switch` works
  runShell = [ ''export NH_FLAKE="''${NH_FLAKE:-$HOME/darwin}"'' ];
}
