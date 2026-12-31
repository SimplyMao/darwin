{
  apps = import ./apps;

  machines = builtins.mapAttrs (_: import ./things) {
    darwin = ./fleet/darwin.nix;
  };
}
