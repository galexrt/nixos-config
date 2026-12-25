{
  config,
  pkgs,
  nixos-hardware,
  ...
}:

{
  imports = [
    nixos-hardware.nixosModules.common-pc-laptop
    nixos-hardware.nixosModules.common-pc-ssd

    ./disko-config.nix

    # Include the results of the hardware scan.
    ./hardware-configuration.nix

    ../../users/atrost.nix
    ../../options/lanzaboote.nix
  ];

  networking.hostName = "finka";

  myConfig.lanzaboote.enable = true;
  myConfig.appimage.enable = true;
  myConfig.virtualisation.enable = true;
  myConfig.binfmt.enable = true;
  myConfig.vpnTools.enable = true;
  myConfig.desktop.sway.enable = true;
  myConfig.gaming.enable = true;
  myConfig.gaming.moonlight.enable = true;
  myConfig.bluetooth.enable = true;
  myConfig.printing.enable = true;
  myConfig.printing.officejetPro7730.enable = true;
  myConfig.windowsApps.enable = true;
  myConfig.ai.tools.enable = true;
  myConfig.ai.amdTools.enable = true;
  myConfig.development.enable = true;
  myConfig.development.kubernetes.enable = true;

  services.xserver.videoDrivers = [ "nvidia" ];

  services.displayManager.noctalia-greeter.settings.session.default = "Sway (NVIDIA)";

  services.displayManager.sessionPackages = [
    (
      (pkgs.writeTextDir "share/wayland-sessions/sway-nvidia.desktop" ''
        [Desktop Entry]
        Name=Sway (NVIDIA)
        Comment=Sway session using the Vulkan renderer
        Exec=/home/atrost/.local/bin/sway-session.sh true
        Type=Application
        DesktopNames=sway
      '').overrideAttrs
        (_: {
          passthru.providedSessions = [ "sway-nvidia" ];
        })
    )
  ];

  home-manager.users.atrost.wayland.windowManager.sway.config = {
    output = {
      eDP-1 = {
        scale = "1";
        adaptive_sync = "on";
        hdr = "on";
        render_bit_depth = "10";
        allow_tearing = "yes";
        max_render_time = "off";
      };
    };
    workspaceOutputAssign = [
      {
        workspace = "1";
        output = "eDP-1";
      }
    ];
  };

  hardware.nvidia = {
    modesetting.enable = true;

    prime = {
      /*
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
      */
      sync.enable = true;

      amdgpuBusId = "PCI:07:00:0";
      nvidiaBusId = "PCI:01:00:0";
    };

    powerManagement = {
      enable = false;
      finegrained = false;
    };

    open = false;

    nvidiaSettings = true;

    # Pin specific driver version - <https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nvidia-x11/default.nix#L42>
    package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
      version = "620.85.02";
      sha256_64bit = "sha256-fk2KHmkMo9S5vVZQ0ZRQuGTvlw600Kizp038uEOV5TQ=";
      sha256_aarch64 = "sha256-h30YwEDEoCJG7wpY3zQ9xgajWTrbn8NCvEnm/Tb4vfI=";
      openSha256 = "sha256-pMAfJikevW482raBJdRBfqMwP9tJemA2znTVJRumPCo=";
      settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
      persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
    };
  };

  services.hardware.openrgb = {
    enable = true;
    package = pkgs.openrgb-with-all-plugins;
  };

  home-manager.users.atrost = {
    home.packages = with pkgs; [
      openrgb-with-all-plugins
    ];
  };

  services.logind = {
    settings = {
      Login = {
        HandleLidSwitch = "ignore";
        HandleLidSwitchExternalPower = "ignore";
        HandleLidSwitchDocked = "ignore";
      };
    };
  };
}
