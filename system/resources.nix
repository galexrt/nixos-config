{ ... }:

{
  services.earlyoom = {
    enable = true;
    freeSwapThreshold = 5;
    freeMemThreshold = 5;
    extraArgs = [
      "-g"
      "--avoid"
      "'^(Xwayland|sway|quickshell|noctalia.*)$'"
      "--prefer"
      "'(^|/)(electron|libreoffice|gimp|__debug_bin.*|java|chromium)$'"
    ];
    enableNotifications = true;
  };

  boot.kernel.sysctl = {
    "fs.inotify.max_user_watches" = 1048576; # default:  8192
    "fs.inotify.max_user_instances" = 1024; # default:   128
    "fs.inotify.max_queued_events" = 32768; # default: 16384
  };

}
