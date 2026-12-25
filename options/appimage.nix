{
  config,
  lib,
  ...
}:

{
  options.myConfig.appimage.enable = lib.mkEnableOption "AppImage support";

  config = lib.mkIf config.myConfig.appimage.enable {
    programs.appimage = {
      enable = true;
      binfmt = true;
    };
  };
}
