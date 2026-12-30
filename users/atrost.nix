{
  config,
  inputs,
  lib,
  nixos-unstable,
  pkgs,
  ...
}:

{
  imports = [
    ./apps/audio.nix
    ./apps/noctalia.nix
  ];

  services.greetd.settings.default_session.user = "greeter";

  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordless-sync-users = [ "atrost" ];
    settings = {
      appearance = {
        scheme = "Synced";
        theme_mode = "dark";
      };
      appearance.wallpaper = {
        path = "${../assets/wallpapers/eva-red-steel.jpg}";
        fill_mode = "crop";
      };
      keyboard.layout = "de";
      session.default = lib.mkDefault "Sway";
      user.default = "atrost";
    };
  };

  services.displayManager.sessionPackages = [
    (
      (pkgs.writeTextDir "share/wayland-sessions/sway.desktop" ''
        [Desktop Entry]
        Name=Sway
        Comment=An i3-compatible Wayland compositor
        Exec=/home/atrost/.local/bin/sway-session.sh
        Type=Application
        DesktopNames=sway
      '').overrideAttrs
        (_: {
          passthru.providedSessions = [ "sway" ];
        })
    )
  ];

  users.users.atrost = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "video"
      "networkmanager"
      "rfkill"
      "power"
      "lp"
      "uucp"
      "network"
      "docker"
      "scanner"
      "dialout"
      "libvirtd"
      "gamemode"
      "disk"
    ]; # Enable ‘sudo’ for the user.
    openssh.authorizedKeys.keys = [
      # atrost SSH RSA key
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAAEAQC6m4WhWiz06iclmil//uT9LIuorqPascQOryrxD59BEk2p/bIBm/ewhd+/B/dN5AfI7uSH1iJUsz2dze08+lTMGtZXcR3j94xgEIr9FiSfpb52rTT+4S2b9dQ3rPVs0hqq3AbQtXp9pnfcVx+qqfzV83Rj61UGlYOy22aGT5OKJcEr06Bwa4lYzmS73xLc2HoPWwsscETO5l34Yn2UjdwQqdd4/I0m1zrRbVJYZrEFKSRY57pz/4OKcTqBiXC+G7ugZ5Vv02IWP1dKGpaJGkaGxN459t7Cq+28VyZmSpg7cyELEqQXJRCN3gQUXSjHv7oP4nAC4YW1jfAO6LQSvrJx+3L3UzA/fzAaSP+gtJO+E84pcSDtcsTcXC5X96lF8kGl8cIljLLq4Qc/R5pyyq+/fJt1ncgzq6Liu+EJ86VPFO8J8AYs7r28/EeEDsS2AQTzDKC/4p43lWDBxXxtqNC+2aYPUr+UqO5AlWi+R5VdSC7fnQqZcsou2jUagDvWrNlhl0lPxW3fLpOOn3XGoIOPXrDYaCPHc8PXHBLtOa1pMgyqSWwg06bvjg4FK1GGphhjkAS1v+QHR36OR0OKDOpDUQdgE/M6GZxV77BreD70UuS9Mf1lZWXwRJoehC6cz+9j8tNnepz0h0IeC6qu7rDrouWoKcitGuySDG6mEB+QSN/ETW5P+X63w+HIiCiXoYfxtwN3whaOP3uwskh5zz0uqqMk/jc9lN7nNWPDru9UAWZItVLb50v/CSYQU9uO3FDzB8QLapqmgV6+2ESrRM2+kmhFrGc61I3/UGX0TkkdqrbeVj0PM7hTUHnbEBE13t0Ry9FD+jEOutKwroxTCrT4L7KXHCudc6ZGuo88OkzWZ8/l4gGBBpkOu9LC4/oujAcSMYgWlYAlTqCZMpuvHdvi42RFhCwTEchqCVrmX/gJsM/MbOXlEcYlTkTIutxk0q7HM22duem7KURrBHtI5UW0Q7IGgxUwpP1Kv99BhFI6aRbQbqew1RbuvZ88m8uE/i8QZAsMdo7N8VezANtSF5DrQDbbuYO+3lpxPpBQOF7NoBVIBwwoBNeRRljGnosrow0Pq/8izaTOx+RbT6KpEVy8P+pCHM0jfF6Ey/gJN55n2saSkLGHU0OPHvzYcF6hpF579I+FKdrrq47M2zTvsE7FFLL/v2Rm20ljCcjkQYH9jzGl6Lpy0pUsyMsmSbE6c13j5fHCA+fG9STo5Da45aV+Z6Q1yBYikI0A0gTaK5Y55k8CjYLgwz+T9FVhCUxg0irbOkjS0GzUnrTwy3HU8CIK7FMlMvnUV0sLDun/3I1ld1M878mUhu4BrSVy2/dXxVW+T3YhpyjQIPpfDXm7exZt atrost@deblap01"
      # atrost SSH ED25519 key
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIACcqbQlcdBFswQafVSTt0OvMkBLwXjTSLhBsqAdo5Gf atrost@debwrk01"
    ];
  };

  programs.noisetorch.enable = true;

  programs.wshowkeys.enable = true;

  home-manager.users.atrost = {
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

    home.username = "atrost";

    home.sessionVariables.BROWSER = "librewolf";

    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        # LibreWolf
        "text/html" = "librewolf.desktop";
        "x-scheme-handler/http" = "librewolf.desktop";
        "x-scheme-handler/https" = "librewolf.desktop";
        "x-scheme-handler/about" = "librewolf.desktop";
        "x-scheme-handler/unknown" = "librewolf.desktop";
        # Thunderbird
        "application/x-extension-ics" = "thunderbird.desktop";
        "message/rfc822" = "thunderbird.desktop";
        "text/calendar" = "thunderbird.desktop";
        "x-scheme-handler/mailto" = "thunderbird.desktop";
        "x-scheme-handler/mid" = "thunderbird.desktop";
        "x-scheme-handler/webcal" = "thunderbird.desktop";
        "x-scheme-handler/webcals" = "thunderbird.desktop";
        # Vesktop
        "x-scheme-handler/discord" = "vesktop.desktop";
        # Ferdium
        "x-scheme-handler/ferdium" = "ferdium.desktop";
        # Slack
        "x-scheme-handler/slack" = "slack.desktop";
        # Steam
        "x-scheme-handler/steam" = "steam.desktop";
      }
      # Luciole
      // lib.genAttrs [
        "application/zip"
        "application/x-tar"
        "application/x-7z-compressed"
        "application/vnd.rar"
        "application/x-rar"
        "application/x-rar-compressed"
        "application/x-compressed-tar"
        "application/x-bzip2-compressed-tar"
        "application/x-bzip-compressed-tar"
        "application/x-xz-compressed-tar"
        "application/x-zstd-compressed-tar"
        "application/gzip"
        "application/x-bzip2"
        "application/x-xz"
        "application/zstd"
      ] (_: "dev.noctalia.luciole.desktop");
    };

    xdg.userDirs = {
      enable = true;
      setSessionVariables = true;
      createDirectories = true;
    };

    imports = [
      inputs.nixcord.homeModules.nixcord

      ./apps/basics.nix
      ./apps/sway.nix
      ./apps/browser.nix
      ./apps/thunderbird.nix
      ./apps/ide.nix
      ./apps/discord.nix
      ./apps/luciole.nix
    ];

    home.packages = with pkgs; [
      # System utilities
      btop
      calc
      dconf
      fastfetch
      file
      ncdu
      nixos-unstable.bazecor # For Dygma keyboard customization
      termdown

      # Archives and file transfers
      cabextract
      filezilla
      transmission_4-qt
      unrar
      zip

      # Network and remote access
      ethtool
      inetutils
      ipcalc
      parsec-bin
      perl5Packages.AppClusterSSH

      # Security
      gopass
      openssl
      sops

      # Social and communications
      ferdium
      slack
      teamspeak6-client

      # Media and entertainment
      #nixos-unstable.beets
      cava
      feishin
      ffmpeg
      grayjay
      pear-desktop
      vlc
      nixos-unstable.yt-dlp

      # Productivity and desktop applications
      chromium
      inputs.chiri.packages.${stdenv.hostPlatform.system}.default
      libreoffice
      mousepad
      naps2
      qalculate-gtk

      # Development + Dev Utilities
      android-tools
      exiftool
      meld
      rom

      # Creative applications
      audacity
      freecad
      gimp
      handbrake
      projectm-sdl-cpp
      orca-slicer
      shotcut
      vhs
      xournalpp

      # PDF
      pdfgrep
      ocrmypdf
    ];

    home.sessionPath = [
      "$HOME/Projects/go/bin"
    ];

    programs.joplin-desktop = {
      enable = true;
      # Temporary workaround from https://github.com/NixOS/nixpkgs/issues/597420#issuecomment-7427354815.
      package = nixos-unstable.joplin-desktop.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [ ../patches/joplin-desktop-fix-clipboard-electron-44.patch ];
      });
      settings = {
        dateFormat = "YYYY-MM-DD";
        "editor" = "code";
        "editor.codeView" = false;
        locale = "en_US";
        "markdown.plugin.softbreaks" = false;
        "markdown.plugin.typographer" = false;
        noteVisiblePanes = [ "editor" ];
        "notes.sortOrder.field" = "order";
        "spellChecker.languages" = [
          "en-US"
          "de-DE"
        ];
        "style.editor.fontSize" = 14;
        theme = 2;
        windowContentZoomFactor = 100;
        richTextBannerDismissed = true;

        "sync.interval" = 300;
        "sync.target" = 5;
        "sync.maxConcurrentConnections" = 8;
      };
    };

    targets.genericLinux.enable = true;

    fonts.fontconfig.enable = true;

    # GPG
    services.gpg-agent = {
      enable = true;
      enableZshIntegration = true;
      enableSshSupport = false;
      defaultCacheTtl = 34560000;
      maxCacheTtl = 34560000;
      maxCacheTtlSsh = 34560000;
      defaultCacheTtlSsh = 34560000;
      pinentry = {
        package = pkgs.pinentry-gnome3;
      };
    };
    programs.gpg = {
      enable = true;
    };

    services.gnome-keyring = {
      enable = true;
      components = [
        "pkcs11"
        "secrets"
        "ssh"
      ];
    };

    services.easyeffects.enable = false;

    services.nextcloud-client = {
      enable = true;
      startInBackground = true;
    };

    programs.obs-studio = {
      enable = true;
      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-vaapi
        droidcam-obs
        obs-pipewire-audio-capture
        obs-teleport
      ];
    };

    dconf = {
      enable = true;
      settings = {
        "org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
        };
      };
    };

    xdg.mime.enable = true;

    gtk = {
      enable = true;
      theme = {
        name = "Flat-Remix-GTK-Blue-Darkest-Solid";
        package = pkgs.flat-remix-gtk;
      };
      font = {
        name = "Hack";
        package = null;
        size = 10;
      };
      iconTheme = {
        name = "Flat-Remix-Blue-Dark";
        package = pkgs.flat-remix-icon-theme;
      };

      gtk3 = {
        extraCss = ''
          @import url("noctalia.css");
        '';
      };
      gtk4 = {
        theme = null;
        extraCss = ''
          @import url("noctalia.css");
        '';
      };
    };

    home.pointerCursor = {
      enable = true;
      name = "phinger-cursors-light";
      package = pkgs.phinger-cursors;
      size = 24;
      gtk.enable = true;
    };

    programs.dbeaver = {
      enable = true;

      settings = {
        "org.jkiss.dbeaver.core" = {
          "connection.closeOnSleep" = "true";
          "dialog.default.folder" = "${config.home-manager.users.atrost.home.homeDirectory}/Projects";
          "eclipse.preferences.version" = "1";
          "navigator.settings.default.preset" = "advanced";
          "tipOfTheDayInitializer.notFirstRun" = "true";
          "ui.auto.update.check" = "false";
          "ui.show.holiday.decorations" = "false";
          "ui.show.tip.of.the.day.on.startup" = "false";
        };
      };
    };
  };

  programs.streamcontroller.enable = false;

  services.scx-loader = {
    enable = true;

    config = {
      default_sched = "scx_lavd";

      scheds = {
        scx_lavd = {
          auto_mode = [
            "--autopilot"
            "--pinned-slice-us"
            "500"
          ];
          gaming_mode = [
            "--performance"
            "--pinned-slice-us"
            "500"
          ];
          lowlatency_mode = [
            "--performance"
            "--pinned-slice-us"
            "500"
          ];
          powersave_mode = [
            "--powersave"
            "--pinned-slice-us"
            "500"
          ];
          server_mode = [
            "--performance"
            "--slice-min-us"
            "3000"
            "--slice-max-us"
            "10000"
            "--pinned-slice-us"
            "3000"
          ];
        };
      };
    };
  };

}
