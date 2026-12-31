machine:
let
  inputs = import ../.tack { };
  inherit (inputs.nixpkgs) lib;
  apps = import ../apps;

  files = lib.filter (lib.hasSuffix ".nix") (map toString (lib.filesystem.listFilesRecursive ./.));

  my = lib.mapAttrs (
    name: same:
    if lib.length same == 1 then
      lib.head same
    else
      throw "my.${name} could be ${lib.concatStringsSep " or " same}"
  ) (lib.groupBy (file: lib.removeSuffix ".nix" (baseNameOf file)) files);
in
inputs.nix-darwin.lib.darwinSystem {
  specialArgs = { inherit my inputs apps; };
  modules = [ machine ];
}
