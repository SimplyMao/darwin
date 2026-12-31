{
  system = {
    activationScripts.postActivation.text = ''
      mdutil -a -i off
    '';

    keyboard = {
      enableKeyMapping = true;
      remapCapsLockToEscape = true;
    };

    defaults = {
      dock = {
        autohide = true;
        autohide-time-modifier = 0.3;
        autohide-delay = 0.0;
        expose-animation-duration = 0.1;
        orientation = "right";
        tilesize = 45;
        magnification = true;
        largesize = 55;
        show-recents = false;
        wvous-bl-corner = 4;
        wvous-br-corner = 1;
        persistent-apps = [
          "/Applications/Nix Apps/Helium.app"
          "/Applications/Nix Apps/Ghostty.app"
          "/System/Applications/Music.app"
          "/System/Applications/Messages.app"
          "/System/Applications/System Settings.app/"
        ];
      };
      NSGlobalDomain = {
        NSWindowShouldDragOnGesture = true;
        AppleInterfaceStyle = "Dark";
        AppleIconAppearanceTheme = "RegularAutomatic";
        "com.apple.trackpad.scaling" = 2.2;
        InitialKeyRepeat = 13;
        KeyRepeat = 2;
      };
      loginwindow.GuestEnabled = false;
      finder = {
        AppleShowAllFiles = true;
        AppleShowAllExtensions = true;
        FXPreferredViewStyle = "clmv";
        ShowPathbar = true;
        ShowStatusBar = false;
        QuitMenuItem = true;
        FXDefaultSearchScope = "SCcf";
        NewWindowTarget = "Other";
        NewWindowTargetPath = "file:///Users/mao/Downloads";
        CreateDesktop = true;
      };
      trackpad = {
        Clicking = true;
        TrackpadThreeFingerDrag = true;
        TrackpadFourFingerVertSwipeGesture = 2;
      };
      CustomUserPreferences."com.apple.WindowManager" = {
        QLEnableTextSelection = true;
        EnableStandardClickToShowDesktop = 1;
        StandardHideDesktopIcons = 1;
      };
      CustomSystemPreferences."com.apple.TimeMachine" = {
        AutoBackup = false;
      };
      CustomUserPreferences."com.apple.HIToolbox" = {
        AppleCurrentKeyboardLayoutInputSourceID = "com.apple.keylayout.Swedish-Pro";
        AppleEnabledInputSources = [
          {
            InputSourceKind = "Keyboard Layout";
            "KeyboardLayout ID" = 7;
            "KeyboardLayout Name" = "Swedish - Pro";
          }
          {
            "Bundle ID" = "com.apple.CharacterPaletteIM";
            InputSourceKind = "Non Keyboard Input Method";
          }
        ];
        AppleInputSourceHistory = [
          {
            InputSourceKind = "Keyboard Layout";
            "KeyboardLayout ID" = 7;
            "KeyboardLayout Name" = "Swedish - Pro";
          }
        ];
        AppleSelectedInputSources = [
          {
            InputSourceKind = "Keyboard Layout";
            "KeyboardLayout ID" = 7;
            "KeyboardLayout Name" = "Swedish - Pro";
          }
        ];
      };
    };
  };
}
