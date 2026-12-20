# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
      "pipe-operators"
    ];
    auto-optimise-store = true;
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;

  # TODO: This is for building raspberry pi image, consider removing it
  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

  networking = {
    hostName = "nixos-laptop"; # Define your hostname.
    networkmanager.enable = true; # Easiest to use and most distros use this by default.
  };

  time.timeZone = "ROC";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "en_US.UTF-8";
  };

  services = {
    gvfs.enable = true;
    # desktopManager.plasma6.enable = true;
    blueman.enable = true;
    upower.enable = true;
    flatpak.enable = true;

    # Enable CUPS to print documents.
    # printing.enable = true;

    # Enable sound.
    pipewire = {
      enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    # Enable touchpad support (enabled default in most desktopManager).
    libinput.enable = true;
    # Enable the OpenSSH daemon.
    openssh.enable = false;
    # Enable the Avahi daemon for mDNS.
    avahi = {
      enable = true;
      nssmdns4 = true;
      nssmdns6 = false;
      settings.publish = {
        disable-publishing = false;
        publish-addresses = true;
        publish-workstation = true;
      };
    };
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # nix things
    home-manager
    nix-init

    # dev tools
    vim
    git

    # langs
    gcc
    clang
    rustc
    cargo
    go
    openjdk
    lua
    python3

    # cli tools
    tree
    jq
    socat
    ffmpeg
    wget
    glib
    gnumake
    zip
    unzip
    ripgrep
    gdb
    file
    openssl

    man-pages
    man-pages-posix

    # cli not tools
    sl
    cmatrix
    figlet
    fastfetch
  ];
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  programs = {
    zsh = {
      enable = true;
    };
    neovim = {
      enable = true;
      defaultEditor = true;
    };

    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # mtr.enable = true;
    ssh = {
      startAgent = true;
    };
    gnupg.agent = {
      enable = true;
    };
    appimage = {
      enable = true;
      binfmt = true;
    };
    nix-ld.enable = true;
  };

  virtualisation = {
    podman.enable = true;
  };

  # List services that you want to enable:

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ 8088 ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  system.copySystemConfiguration = false;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how to actually do that.
  system.stateVersion = "24.05"; # Do NOT change this value.
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
}
