{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.gaming;
in
{
  options.myConfig.gaming = {
    enable = lib.mkEnableOption "gaming support";
    moonlight.enable = lib.mkEnableOption "the Moonlight game streaming client";
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.moonlight.enable {
      home-manager.users.atrost.home.packages = [ pkgs.moonlight-qt ];
    })
    (lib.mkIf cfg.enable {
      home-manager.users.atrost.home.packages = with pkgs; [
        gamescope
        protontricks
        protonup-qt
      ];

      hardware = {
        graphics.enable32Bit = true;
        steam-hardware.enable = true;
      };

      programs = {
        steam = {
          enable = true;
          remotePlay.openFirewall = true;
          localNetworkGameTransfers.openFirewall = true;
        };
        gamemode = {
          enable = true;
          enableRenice = false;
        };
        nix-ld.libraries = lib.mkAfter (pkgs.steam-run.args.multiPkgs pkgs);
      };
    })
  ];
}
