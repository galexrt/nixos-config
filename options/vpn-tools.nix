{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.vpnTools;
in
{
  options.myConfig.vpnTools = {
    enable = lib.mkEnableOption "VPN and VPN tools";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ pkgs.wireguard-tools ];

    home-manager.users.atrost.home.packages = with pkgs; [
      ivpn-ui
      openvpn
      tailscale-systray
    ];

    services.tailscale = {
      enable = true;
      openFirewall = true;
      extraUpFlags = [
        "--operator=atrost"
      ];
    };

    services.ivpn.enable = true;
  };
}
