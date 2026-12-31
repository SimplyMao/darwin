{ lib, ... }:
let
  # nami (namios.dev): its installer can't edit nix-darwin's /etc/zshrc and /etc/bashrc
  nami = ''
    if [ -e /nix/var/nami/nami.sh ]; then . /nix/var/nami/nami.sh; fi
  '';
in
{
  programs.zsh = {
    enable = true;
    promptInit = ''
      PS1='%~ λ '
    '';
    interactiveShellInit = nami;
  };

  programs.bash.interactiveShellInit = nami;

  environment.systemPath = lib.mkBefore [ "$HOME/.local/bin" ];
}
