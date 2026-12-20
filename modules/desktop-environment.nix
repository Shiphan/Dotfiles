{ pkgs, self-pkgs, ... }:

{
  home.packages = with pkgs; [
    kitty
    wezterm
    alacritty
    # ghostty

    rofi
    hyprlauncher
    pulseaudio
    pwvucontrol
    hyprpwcenter
    helvum
    qpwgraph
    easyeffects
    networkmanagerapplet

    vlc
    mpv
    nautilus
    gnome-system-monitor
    loupe
    kdePackages.dolphin
    kdePackages.gwenview # image viewer
    kdePackages.kalk
    kdePackages.qtwayland
    kdePackages.qtsvg

    eww
    quickshell
    (hyprlock.overrideAttrs (previousAttrs: {
      buildInputs = (previousAttrs.buildInputs or [ ]) ++ [
        muparser
      ];
      patches = (previousAttrs.patches or [ ]) ++ [
        # Add support for mixed percentage/pixel in one axis of a layout value
        # (fetchpatch2 {
        #   url = "https://github.com/Shiphan/hyprlock/commit/d9e53881e729a6be304ab5b30018bd5124306e70.patch";
        #   hash = "sha256-UKal1aEnorjzCTroox0DCb+ZvcWHsFVy/vkZ5WDMMqQ=";
        # })
        # Add support for expression in layout value
        (fetchpatch2 {
          url = "https://github.com/Shiphan/hyprlock/commit/3664133982b84cb57e12471a2d34dd84b2a76155.patch";
          hash = "sha256-IpgmnTbviu/c3EwSqHmfjIYJCLUZRCu4qk/jXnYRLiI=";
        })
      ];
    }))
    hyprpaper
    hyprsunset
    hyprpicker
    hyprsysteminfo
    hyprland-qt-support
    dunst
    adwaita-icon-theme

    hypridle
    grim
    slurp
    cliphist
    playerctl
    brightnessctl
    self-pkgs.snackdaemon
  ];
  systemd.user.targets = {
    hyprland-session = {
      Unit = {
        Description = "Hyprland session";
        BindsTo = "graphical-session.target";
        Wants = "graphical-session-pre.target";
        After = "graphical-session-pre.target";
        PropagatesStopTo = "graphical-session.target";
      };
    };
  };
}
