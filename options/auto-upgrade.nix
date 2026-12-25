{
  config,
  lib,
  ...
}:

{
  options.myConfig.autoUpgrade.enable = lib.mkEnableOption "automatic flake-based system upgrades";

  config = lib.mkIf config.myConfig.autoUpgrade.enable {
    system.autoUpgrade = {
      enable = true;
      flake = "github:galexrt/nixos-config/main#${config.networking.hostName}";
      upgrade = false;
      dates = lib.mkDefault "daily";
      allowReboot = lib.mkDefault false;
    };
  };
}
