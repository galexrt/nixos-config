{
  config,
  lib,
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
    services.tailscale = {
      enable = true;
      extraUpFlags = [
        "--operator=atrost"
      ];
    };

    services.ivpn.enable = true;
  };
}
