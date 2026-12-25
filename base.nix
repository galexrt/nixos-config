{
  config,
  inputs,
  lib,
  nixos-unstable,
  nixpkgs-master,
  pkgs,
  nur,
  ...
}:

{
  imports = [
    ./options/ai.nix
    ./options/appimage.nix
    ./options/auto-upgrade.nix
    ./options/binfmt.nix
    ./options/bluetooth.nix
    ./options/desktop.nix
    ./options/development.nix
    ./options/gaming.nix
    ./options/printing.nix
    ./options/virtualisation.nix
    ./options/vpn-tools.nix
    ./options/windows-apps.nix
    ./system/desktop.nix
    ./system/networking.nix
    ./system/nix.nix
    ./system/resources.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = lib.mkDefault true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.plymouth.enable = lib.mkDefault false;
  boot.supportedFilesystems = [ "btrfs" ];
  boot.swraid.enable = false;

  # Linux kernel
  boot.kernelPackages = lib.mkDefault (pkgs.linuxPackagesFor (pkgs.linuxKernel.kernels.linux_7_3));

  hardware = {
    enableAllFirmware = true;

    acpilight = {
      enable = true;
    };

    graphics = {
      enable = true;
    };
  };

  nixpkgs.config = {
    allowUnfree = true;
    allowUnfreePredicate = (_: true);
    packageOverrides = _: { nur = nur; };
  };

  nixpkgs.overlays = [
    (final: prev: {
      teamspeak6-client = prev.teamspeak6-client.overrideAttrs (_: rec {
        version = "6.0.0-beta5.3";

        src = prev.fetchurl {
          url = "https://files.teamspeak-services.com/pre_releases/client/${version}/teamspeak-client.tar.xz";
          hash = "sha256-huSjPe8suSKbhvvaNLsRKYVfu76YcM6oIUGZFL83jTU=";
        };
      });
    })
  ];

  home-manager = {
    useUserPackages = true;
    useGlobalPkgs = true;
    extraSpecialArgs = {
      inherit inputs nixos-unstable nixpkgs-master;
    };
  };

  # Set your time zone.
  time.timeZone = lib.mkDefault "Europe/Berlin";

  # Select internationalisation properties.
  i18n.defaultLocale = lib.mkDefault "en_US.UTF-8";
  console = {
    # font = "Lat2-Terminus16";
    keyMap = "de";
    # useXkbConfig = true; # use xkbOptions in tty.
  };

  services.dbus.enable = true;

  programs.zsh = {
    enable = true;
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    brightnessctl
    curl
    dig
    git
    gnumake
    gparted
    gptfdisk
    htop
    iotop
    jq
    (config.boot.kernelPackages).cpupower
    lm_sensors
    lsof
    mtr
    nixpkgs-fmt
    nvme-cli
    parallel
    parted
    pciutils
    pkg-config
    powertop
    restic
    rsync
    smartmontools
    traceroute
    tree
    unzip
    usbutils
    vim
    wget
    yq
  ];

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = false;
  };

  services.gnome.gnome-keyring.enable = false;

  services.power-profiles-daemon.enable = true;

  services.upower.enable = true;

  security.polkit.enable = true;

  # Allow sudo without password
  security.sudo.wheelNeedsPassword = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  system.copySystemConfiguration = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
