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
      # atrost SSH RSA key
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAAEAQC6m4WhWiz06iclmil//uT9LIuorqPascQOryrxD59BEk2p/bIBm/ewhd+/B/dN5AfI7uSH1iJUsz2dze08+lTMGtZXcR3j94xgEIr9FiSfpb52rTT+4S2b9dQ3rPVs0hqq3AbQtXp9pnfcVx+qqfzV83Rj61UGlYOy22aGT5OKJcEr06Bwa4lYzmS73xLc2HoPWwsscETO5l34Yn2UjdwQqdd4/I0m1zrRbVJYZrEFKSRY57pz/4OKcTqBiXC+G7ugZ5Vv02IWP1dKGpaJGkaGxN459t7Cq+28VyZmSpg7cyELEqQXJRCN3gQUXSjHv7oP4nAC4YW1jfAO6LQSvrJx+3L3UzA/fzAaSP+gtJO+E84pcSDtcsTcXC5X96lF8kGl8cIljLLq4Qc/R5pyyq+/fJt1ncgzq6Liu+EJ86VPFO8J8AYs7r28/EeEDsS2AQTzDKC/4p43lWDBxXxtqNC+2aYPUr+UqO5AlWi+R5VdSC7fnQqZcsou2jUagDvWrNlhl0lPxW3fLpOOn3XGoIOPXrDYaCPHc8PXHBLtOa1pMgyqSWwg06bvjg4FK1GGphhjkAS1v+QHR36OR0OKDOpDUQdgE/M6GZxV77BreD70UuS9Mf1lZWXwRJoehC6cz+9j8tNnepz0h0IeC6qu7rDrouWoKcitGuySDG6mEB+QSN/ETW5P+X63w+HIiCiXoYfxtwN3whaOP3uwskh5zz0uqqMk/jc9lN7nNWPDru9UAWZItVLb50v/CSYQU9uO3FDzB8QLapqmgV6+2ESrRM2+kmhFrGc61I3/UGX0TkkdqrbeVj0PM7hTUHnbEBE13t0Ry9FD+jEOutKwroxTCrT4L7KXHCudc6ZGuo88OkzWZ8/l4gGBBpkOu9LC4/oujAcSMYgWlYAlTqCZMpuvHdvi42RFhCwTEchqCVrmX/gJsM/MbOXlEcYlTkTIutxk0q7HM22duem7KURrBHtI5UW0Q7IGgxUwpP1Kv99BhFI6aRbQbqew1RbuvZ88m8uE/i8QZAsMdo7N8VezANtSF5DrQDbbuYO+3lpxPpBQOF7NoBVIBwwoBNeRRljGnosrow0Pq/8izaTOx+RbT6KpEVy8P+pCHM0jfF6Ey/gJN55n2saSkLGHU0OPHvzYcF6hpF579I+FKdrrq47M2zTvsE7FFLL/v2Rm20ljCcjkQYH9jzGl6Lpy0pUsyMsmSbE6c13j5fHCA+fG9STo5Da45aV+Z6Q1yBYikI0A0gTaK5Y55k8CjYLgwz+T9FVhCUxg0irbOkjS0GzUnrTwy3HU8CIK7FMlMvnUV0sLDun/3I1ld1M878mUhu4BrSVy2/dXxVW+T3YhpyjQIPpfDXm7exZt atrost@deblap01"
      # atrost SSH ED25519 key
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

    home.sessionVariables.BROWSER = "firefox";

    xdg.userDirs = {
      enable = true;
      setSessionVariables = true;
      createDirectories = true;
      desktop = "${config.home.homeDirectory}/Desktop";
      documents = "${config.home.homeDirectory}/Dokumente";
      music = "${config.home.homeDirectory}/Musik";
      pictures = "${config.home.homeDirectory}/Bilder";
      publicShare = "${config.home.homeDirectory}/Öffentlich";
      templates = "${config.home.homeDirectory}/Vorlagen";
    };

    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "text/html" = "firefox.desktop";
        "x-scheme-handler/http" = "firefox.desktop";
        "x-scheme-handler/https" = "firefox.desktop";
      };
    };

    xdg.dataFile =
      lib.mapAttrs
        (_: name: {
          text = ''
            [Desktop Entry]
            Type=Application
            Name=${name}
            NoDisplay=true
          '';
        })
        {
          "applications/org.kde.discover.desktop" = "Discover";
          "applications/org.kde.partitionmanager.desktop" = "KDE Partition Manager";
          "applications/org.kde.isoimagewriter.desktop" = "ISO Image Writer";
          "applications/org.kde.ksystemlog.desktop" = "KSystemLog";
          "applications/hardinfo2.desktop" = "Hardinfo2";
        };

    # Keep these files writable so Plasma can update other settings normally.
    home.activation.plasmaAccessibility = config.lib.dag.entryAfter [ "writeBoundary" ] ''
      run mkdir -p "$HOME/.config"
      # Apply the initial theme once, leaving later changes to the user intact.
      if [ ! -e "$HOME/.config/ana-breeze-dark-initialized" ]; then
        run env QT_QPA_PLATFORM=offscreen \
          XDG_DATA_DIRS="${pkgs.kdePackages.plasma-workspace}/share:${pkgs.kdePackages.breeze}/share:''${XDG_DATA_DIRS:-/usr/local/share:/usr/share}" \
          ${pkgs.kdePackages.plasma-workspace}/bin/plasma-apply-lookandfeel --apply org.kde.breezedark.desktop
        run touch "$HOME/.config/ana-breeze-dark-initialized"
      fi
      run ${pkgs.kdePackages.kconfig}/bin/kwriteconfig6 --file kdeglobals --group General --key font "Noto Sans,11,-1,5,50,0,0,0,0,0"
      run ${pkgs.kdePackages.kconfig}/bin/kwriteconfig6 --file kcminputrc --group Mouse --key cursorSize 28
      run ${pkgs.kdePackages.kconfig}/bin/kwriteconfig6 --file kcminputrc --group Keyboard --key NumLock 0
    '';

    home.packages = with pkgs; [
      libreoffice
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
    };

    # Add the scanner once without overwriting the user's other favorites.
    systemd.user.services.ana-scanner-favorite = {
      Unit = {
        Description = "Add Document Scanner to Plasma favorites";
        After = [ "plasma-plasmashell.service" ];
        ConditionPathExists = "!%h/.local/state/ana-scanner-favorite-added";
      };
      Service = {
        Type = "oneshot";
        ExecStart = pkgs.writeShellScript "ana-scanner-favorite" ''
          set -eu
          ${pkgs.systemd}/bin/busctl --user call org.kde.ActivityManager \
            /ActivityManager/Resources/Linking \
            org.kde.ActivityManager.ResourcesLinking LinkResourceToActivity sss \
            org.kde.plasma.favorites.applications \
            applications:org.gnome.SimpleScan.desktop :global
          mkdir -p "$HOME/.local/state"
          touch "$HOME/.local/state/ana-scanner-favorite-added"
        '';
      };
      Install.WantedBy = [ "plasma-workspace.target" ];
    };

    systemd.user.services.ana-libreoffice-favorites = {
      Unit = {
        Description = "Add LibreOffice and Writer to Plasma favorites";
        After = [ "plasma-plasmashell.service" ];
        ConditionPathExists = "!%h/.local/state/ana-libreoffice-favorites-added";
      };
      Service = {
        Type = "oneshot";
        ExecStart = pkgs.writeShellScript "ana-libreoffice-favorites" ''
          set -eu
          for desktop in startcenter.desktop writer.desktop; do
            ${pkgs.systemd}/bin/busctl --user call org.kde.ActivityManager \
              /ActivityManager/Resources/Linking \
              org.kde.ActivityManager.ResourcesLinking LinkResourceToActivity sss \
              org.kde.plasma.favorites.applications \
              "applications:$desktop" :global
          done
          mkdir -p "$HOME/.local/state"
          touch "$HOME/.local/state/ana-libreoffice-favorites-added"
        '';
      };
      Install.WantedBy = [ "plasma-workspace.target" ];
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
