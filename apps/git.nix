{ pkgs, inputs, ... }:
# Installed through things/tools.nix; jj uses it for clone/fetch/push.
let
  user = {
    name = "SimplyMao";
    email = "maoirymden@proton.me";
  };
in
inputs.wrapper-modules.wrappers.git.wrap {
  inherit pkgs;
  package = pkgs.git;
  settings = {
    inherit user;
    # https logins go through the macOS keychain
    credential.helper = "${pkgs.git}/bin/git-credential-osxkeychain";
  };
  passthru = { inherit user; };
}
