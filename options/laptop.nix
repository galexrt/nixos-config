{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.laptop;
in
{
  options.myConfig.laptop = {
    brightness = lib.mkEnableOption "Enable (laptop) brightness control.";
  };

  config = lib.mkIf cfg.brightness {
    hardware.acpilight.enable = true;
    environment.systemPackages = with pkgs; [ brightnessctl ];
  };
}
