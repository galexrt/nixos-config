{ lib, pkgs, ... }:

{
  imports = [
    ./apps/audio.nix
  ];

  users.users.ltrost = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "video"
      "networkmanager"
      "rfkill"
      "power"
      "lp"
      "uucp"
      "network"
      "scanner"
      "dialout"
      "gamemode"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIACcqbQlcdBFswQafVSTt0OvMkBLwXjTSLhBsqAdo5Gf atrost@debwrk01"
    ];
  };

  home-manager.users.ltrost = { config, ... }: {

    # This value determines the Home Manager release that your
    # configuration is compatible with. This helps avoid breakage
    # when a new Home Manager release introduces backwards
    # incompatible changes.
    #
    # You can update Home Manager without changing this value. See
    # the Home Manager release notes for a list of state version
    # changes in each release.
    home.stateVersion = "26.05";

    # Let Home Manager install and manage itself.
    programs.home-manager.enable = true;

    home.username = "ltrost";

    xdg.userDirs = {
      enable = true;
      setSessionVariables = true;
      createDirectories = true;
      desktop = "${config.home.homeDirectory}/Desktop";
    };

    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "text/html" = "firefox.desktop";
        "x-scheme-handler/http" = "firefox.desktop";
        "x-scheme-handler/https" = "firefox.desktop";
      };
    };

    # Keep these files writable so Plasma can update other settings normally.
    home.activation.plasmaAccessibility = config.lib.dag.entryAfter [ "writeBoundary" ] ''
      run mkdir -p "$HOME/.config"
      run ${pkgs.kdePackages.kconfig}/bin/kwriteconfig6 --file kdeglobals --group General --key font "Noto Sans,11,-1,5,50,0,0,0,0,0"
      run ${pkgs.kdePackages.kconfig}/bin/kwriteconfig6 --file kcminputrc --group Mouse --key cursorSize 28
    '';

    home.packages = with pkgs; [
      nextcloud-client
      simple-scan
    ];

    programs.firefox = {
      enable = true;
      languagePacks = [ "de" ];
      profiles.default = {
        isDefault = true;
        settings."intl.locale.requested" = "de";
        extensions.packages = [ pkgs.nur.repos.rycee.firefox-addons.ublock-origin ];
      };
    };

    home.file = {
      "Desktop/Firefox.desktop" = {
        executable = true;
        text = ''
          [Desktop Entry]
          Type=Application
          Name=Firefox
          Icon=firefox
          Exec=${config.programs.firefox.finalPackage}/bin/firefox %u
          Terminal=false
        '';
      };
      "Desktop/Simple-Scan.desktop" = {
        executable = true;
        text = ''
          [Desktop Entry]
          Type=Application
          Name=Document Scanner
          Name[de]=Dokumente scannen
          Icon=org.gnome.SimpleScan
          Exec=${pkgs.simple-scan}/bin/simple-scan
          Terminal=false
        '';
      };
      "Desktop/Nextcloud.desktop" = {
        executable = true;
        text = ''
          [Desktop Entry]
          Type=Application
          Name=Nextcloud
          Icon=Nextcloud
          Exec=${pkgs.nextcloud-client}/bin/nextcloud
          Terminal=false
        '';
      };
    };

    xdg.configFile."autostart/nextcloud.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=Nextcloud
      Exec=${pkgs.nextcloud-client}/bin/nextcloud --background
      Terminal=false
      X-GNOME-Autostart-enabled=true
    '';
  };
}
