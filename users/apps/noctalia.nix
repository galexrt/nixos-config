{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

{
  options.myConfig.noctalia.hibernate.enable = lib.mkEnableOption "the Noctalia session menu hibernate button";

  config.home-manager.users.atrost = {
    imports = [ inputs.noctalia.homeModules.default ];
    # Dependencies for the Noctalia community screen toolkit plugin.
    home.packages = with pkgs; [
      slurp
      hyprpicker
      (tesseract.override {
        enableLanguages = [
          "eng"
          "deu"
        ];
      })
      imagemagick
      zbar
      qrencode
      curl
      jq
      ffmpeg # Provides both ffmpeg and ffprobe.
      coreutils # Provides stat.
      procps # Provides pkill.
      xdg-utils # Provides xdg-open.
      pulseaudio # Provides pactl.

      # Recording backends.
      gpu-screen-recorder
      wl-screenrec
      wf-recorder

      # Optional OCR translation support.
      translate-shell
    ];

    home.file."noctalia-face" = {
      executable = true;
      source = ../../assets/.face;
      target = ".face";
    };

    programs.noctalia = {
      enable = true;
      settings = {
        accessibility = {
          high_contrast = true;
          ui_scale = 0.9;
        };
        bar.main = {
          background_opacity = 0.65;
          capsule = true;
          capsule_opacity = 0.95;
          center = [
            "sway_mode"
            "taskbar"
          ];
          dead_zone = {
            actions = {
              right = "none";
            };
          };
          end = [
            "network"
            "sysmon_network_rx"
            "sysmon_network_tx"
            "battery"
            "caffeine"
            "bluetooth"
            "notifications"
            "privacy"
            "input_volume"
            "output_volume"
            "tray"
            "clock"
            "session"
          ];
          margin_edge = 0;
          margin_ends = 0;
          radius_top_left = 0;
          radius_top_right = 0;
          padding = 2;
          position = "top";
          radius = 10;
          start = [
            "sysmon_cpu"
            "sysmon_cpu_freq"
            "temp"
            "ram"
            "sysmon_disk"
            "brightness"
            "nightlight"
            "power_profile"
            "audio_visualizer"
            "media"
            "weather"
            "recorder"
            "screen_toolkit"
          ];
          widget_spacing = 4;
          thickness = 24;
        };
        brightness.enable_ddcutil = false;
        desktop_widgets.enabled = false;
        dock.enabled = false;
        idle = {
          behavior_order = [
            "lock"
            "screen-off"
            "lock-and-suspend"
          ];
          pre_action_fade_seconds = 3;
          behavior = {
            lock = {
              action = "lock";
              enabled = true;
              timeout = 300.0;
            };
            "lock-and-suspend" = {
              action = "lock_and_suspend";
              enabled = false;
              timeout = 900.0;
            };
            "screen-off" = {
              action = "screen_off";
              enabled = true;
              timeout = 600.0;
            };
          };
        };
        location = {
          address = "Karlsruhe, Germany";
          auto_locate = false;
        };
        lockscreen = {
          blur_intensity = 0.0;
          blurred_desktop = false;
          enabled = true;
          fingerprint = false;
          tint_intensity = 0.0;
          transition = [ "crt" ];
        };
        lockscreen_widgets = {
          enabled = true;
          schema_version = 2;
          widget_order = [
            "lockscreen-login-box@DP-1"
            "lockscreen-login-box@DP-2"
            "lockscreen-login-box@eDP-1"
            "lockscreen-widget-0000000000000002"
          ];
          grid = {
            cell_size = 16;
            major_interval = 4;
            visible = true;
          };

          # Lock screen login box settings for each output
          ## Desktop outputs
          widget."lockscreen-login-box@DP-1" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 1280.0;
            cy = 1258.0;
            output = "DP-2";
            placement_height = 1440.0;
            placement_width = 2560.0;
            rotation = 0.0;
            type = "login_box";
            settings = {
              background_color = "surface_variant";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_session_buttons = true;
              show_unlock_hint = false;
              show_weather = true;
            };
          };
          widget."lockscreen-login-box@DP-2" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 1280.0;
            cy = 1258.0;
            output = "DP-2";
            placement_height = 1440.0;
            placement_width = 2560.0;
            rotation = 0.0;
            type = "login_box";
            settings = {
              background_color = "surface_variant";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_session_buttons = true;
              show_unlock_hint = false;
              show_weather = true;
            };
          };

          ## Laptop outputs
          widget."lockscreen-login-box@eDP-1" = {
            box_height = 196.0;
            box_width = 810.0;
            cx = 1280.0;
            cy = 1418.0;
            output = "eDP-1";
            placement_height = 1600.0;
            placement_width = 2560.0;
            rotation = 0.0;
            type = "login_box";
            settings = {
              background_color = "surface_variant";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_session_buttons = true;
              show_unlock_hint = false;
              show_weather = true;
            };
          };
        };
        nightlight = {
          enabled = true;
          temperature_day = 6500;
          temperature_night = 4000;
        };
        notification = {
          background_opacity = 1.0;
          enable_daemon = true;
          keep_dismissed_in_history = false;
          layer = "overlay";
          monitors = [ "DP-1" ];
          position = "top_right";
          history_retention_hours = 24;
        };
        osd = {
          background_opacity = 1.0;
          hide_delay_ms = 2000;
          layer = "overlay";
          position = "top_right";
          monitors = [ "DP-1" ];
          kinds = {
            media = false;
          };
        };
        plugins = {
          auto_update = "all";
          enabled = [
            "noctalia/screen_recorder"
            "alexander/screen-toolkit"
            "ismay/sway-mode"
          ];
          source = [
            {
              enabled = true;
              kind = "git";
              location = "https://github.com/noctalia-dev/official-plugins";
              name = "official";
            }
            {
              enabled = true;
              kind = "git";
              location = "https://github.com/noctalia-dev/community-plugins";
              name = "community";
            }
          ];
        };
        shell = {
          avatar_path = "/home/atrost/.face";
          clipboard_enabled = false;
          font_family = "Hack";
          telemetry_enabled = false;
          animation.enabled = false;
          greeter_sync = {
            auto_sync = true;
          };
          launcher = {
            app_grid = false;
            auto_paste = "off";
            categories = true;
            compact = true;
            fetch_exchange_rates = false;
            sort_by_usage = true;
            providers = {
              session.global = true;
              windows.global = false;
            };
          };
          panel = {
            borders = false;
            control_center_placement = "attached";
            polkit_position = "center";
            shadow = false;
            transparency_mode = "glass";
            session_placement = "floating";
            session_position = "center";
          };
          screenshot = {
            confirm_region = true;
            remember_last_region = true;
          };
          shadow.alpha = 0.0;
          session = {
            actions = [
              {
                action = "lock";
                countdown_seconds = 0.0;
                enabled = true;
                shortcut = "1";
                variant = "default";
              }
              {
                action = "logout";
                countdown_seconds = 5.0;
                enabled = true;
                shortcut = "2";
                variant = "default";
              }
              {
                action = "lock_and_suspend";
                countdown_seconds = 5.0;
                enabled = true;
                shortcut = "3";
                variant = "default";
              }
              {
                action = "command";
                command = "systemctl hibernate";
                countdown_seconds = 5.0;
                enabled = config.myConfig.noctalia.hibernate.enable;
                glyph = "hibernate";
                label = "Lock & Hibernate";
                shortcut = "4";
                variant = "default";
              }
              {
                action = "reboot";
                countdown_seconds = 5.0;
                enabled = true;
                shortcut = "5";
                variant = "default";
              }
              {
                action = "shutdown";
                countdown_seconds = 5.0;
                enabled = true;
                shortcut = "6";
                variant = "destructive";
              }
            ];
          };
        };
        theme = {
          builtin = "Catppuccin";
          community_palette = "Occult Umbral"; # or "Seoul256 Hard"
          mode = "dark";
          pure_black_dark = true;
          shell_mode = "dark";
          source = "community";
          wallpaper_scheme = "faithful";
          templates = {
            builtin_ids = [
              "gtk3"
              "gtk4"
              "luciole"
              "qt"
              "sway"
            ];
            community_ids = [
              "gimp"
              "thunderbird"
              "tmux"
            ];
            enable_builtin_templates = true;
          };
        };
        wallpaper = {
          directory = "/home/atrost/Pictures/Wallpapers";
          edge_smoothness = 0.05;
          enabled = true;
          fill_color = "#000000";
          fill_mode = "crop";
          transition = [ "crt" ];
          transition_duration = 1500;
          transition_on_startup = false;
          automation = {
            enabled = false;
            interval_seconds = 300;
            order = "alphabetical";
            recursive = true;
          };
          default.path = "/home/atrost/Pictures/Wallpapers/eva-red-steel.jpg";
          last.path = "/home/atrost/Pictures/Wallpapers/eva-red-steel.jpg";
          monitors.eDP-1.path = "/home/atrost/Pictures/Wallpapers/eva-red-steel.jpg";
        };
        weather = {
          effects = true;
          enabled = true;
          unit = "celsius";
        };
        widget = {
          audio_visualizer = {
            width = 125;
            show_when_idle = true;
            actions = {
              middle = "none";
            };
          };
          battery = {
            actions = {
              middle = "none";
            };
          };
          bluetooth = {
            actions = {
              middle = "none";
            };
          };
          brightness = {
            actions = {
              middle = "none";
            };
          };
          caffeine = {
            actions = {
              middle = "none";
            };
          };
          clock = {
            format = "{:%H:%M:%S %a %d.%m.%Y}";
            tooltip_format = "{:%H:%M:%S %a, %b %d}";
            actions = {
              middle = "none";
            };
          };
          media = {
            show_album_art = true;
            show_progress_ring = true;
            artist_first = true;
            hide_when_no_media = true;
            max_length = 180;
            show_progress = true;
            title_scroll = "on_hover";
            actions = {
              middle = "none";
            };
          };
          recorder = {
            type = "noctalia/screen_recorder:recorder";
            actions = {
              middle = "none";
            };
          };
          screen_toolkit = {
            type = "alexander/screen-toolkit:widget";
            actions = {
              middle = "none";
            };
          };
          sway_mode = {
            type = "ismay/sway-mode:sway-mode";
            actions = {
              middle = "none";
            };
          };
          network = {
            show_label = true;
            show_vpn_label = true;
            actions = {
              middle = "none";
              right = "none";
            };
          };
          nightlight = {
            actions = {
              middle = "none";
            };
          };
          notifications = {
            actions = {
              middle = "none";
            };
          };
          output_volume = {
            actions = {
              middle = "none";
            };
          };
          power_profile = {
            actions = {
              middle = "none";
            };
          };
          privacy = {
            actions = {
              middle = "none";
            };
          };
          ram = {
            label_min_width = 32;
            stat = "ram_pct";
            visualization = "none";
            actions = {
              middle = "none";
            };
          };
          "sysmon_cpu" = {
            label_min_width = 32;
            metric = "cpu";
            type = "sysmon";
            visualization = "none";
            actions = {
              middle = "none";
            };
          };
          "sysmon_cpu_freq" = {
            label_min_width = 58;
            stat = "cpu_freq";
            type = "sysmon";
            visualization = "none";
            actions = {
              middle = "none";
            };
          };
          "sysmon_disk" = {
            label_min_width = 64;
            stat = "disk_free";
            type = "sysmon";
            visualization = "none";
            actions = {
              middle = "none";
            };
          };
          "sysmon_network_rx" = {
            label_min_width = 72;
            metric = "network";
            stat = "net_rx";
            type = "sysmon";
            visualization = "none";
            actions = {
              middle = "none";
            };
          };
          "sysmon_network_tx" = {
            label_min_width = 72;
            metric = "network";
            stat = "net_tx";
            type = "sysmon";
            visualization = "none";
            actions = {
              middle = "none";
            };
          };
          taskbar = {
            group_by_workspace = true;
            hide_empty_workspaces = true;
            focused_output_only = true;
          };
          temp = {
            label_min_width = 32;
            visualization = "none";
            actions = {
              middle = "none";
            };
          };
          workspaces = {
            active_pill_size = 1.0;
            actions = {
              middle = "none";
            };
          };
          input_volume = {
            actions = {
              middle = "none";
            };
          };
          session = {
            actions = {
              middle = "none";
            };
          };
          tray = {
            actions = {
              middle = "none";
            };
          };
          weather = {
            actions = {
              middle = "none";
            };
          };
        };
      };
    };
  };
}
