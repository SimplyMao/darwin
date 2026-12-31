{ inputs, config, ... }:
{
  imports = [ inputs.nix-homebrew.darwinModules.nix-homebrew ];

  nix-homebrew = {
    enable = true;
    enableRosetta = false;
    user = "mao";
    taps = {
      "homebrew/homebrew-core" = inputs.homebrew-core;
      "homebrew/homebrew-cask" = inputs.homebrew-cask;
    };
    mutableTaps = true;
  };

  homebrew = {
    enable = true;
    taps = builtins.attrNames config.nix-homebrew.taps ++ [ "jurplel/tap" ];
    casks = [
      "tinycast"
      "jurplel/tap/instant-space-switcher"
    ];
    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "uninstall";
    };
  };

  launchd.user.agents = {
    tinycast = {
      serviceConfig = {
        ProgramArguments = [
          "/usr/bin/open"
          "/Applications/Tinycast.app"
        ];
        RunAtLoad = true;
      };
    };
    "instant-space-switcher" = {
      serviceConfig = {
        ProgramArguments = [
          "/usr/bin/open"
          "/Applications/InstantSpaceSwitcher.app"
        ];
        RunAtLoad = true;
      };
    };
  };
}
