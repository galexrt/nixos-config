{
  config,
  lib,
  nixos-hardware,
  ...
}:

{
  imports = [
    nixos-hardware.nixosModules.common-pc-ssd

    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ./disko-config.nix

    ../../users/ltrost.nix
    ../../options/lanzaboote.nix
  ];

  networking.hostName = "ana";

  myConfig = {
    desktop.kde.enable = true;
    bluetooth.enable = true;
    printing.enable = true;
    lanzaboote.enable = true;
  };

  boot.lanzaboote.extraEfiSysMountPoints = [ "/boot-secondary" ];
  boot.lanzaboote.autoGenerateKeys.enable = true;
  boot.loader.systemd-boot.consoleMode = "max";
  boot.plymouth = {
    enable = true;
    theme = "breeze";
  };

  i18n.defaultLocale = "de_DE.UTF-8";
  services.xserver.xkb.layout = "de";
  hardware.bluetooth.powerOnBoot = false;

  # Keep a separate key-based administrative login.
  users.users.atrost = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = config.users.users.ltrost.openssh.authorizedKeys.keys;
  };

  networking.firewall.enable = lib.mkForce true;
  services.openssh.settings.PasswordAuthentication = false;

  system.autoUpgrade = {
    flake = "github:galexrt/nixos-config/main#ana";
    upgrade = false;
    dates = "daily";
    allowReboot = false;
  };

  hardware.printers = {
    ensureDefaultPrinter = "HP_OfficeJet_Pro_8720";
    ensurePrinters = [
      {
        name = "HP_OfficeJet_Pro_8720";
        location = "Home";
        deviceUri = "socket://172.16.8.16:9100";
        model = "HP/hp-officejet_pro_8720.ppd.gz";
      }
    ];
  };

  services.displayManager = {
    autoLogin.enable = true;
    autoLogin.user = "ltrost";
  };
}
