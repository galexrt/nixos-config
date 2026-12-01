{ inputs, pkgs, ... }:

{
  imports = [ inputs.luciole.homeModules.default ];

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        view_mode = "grid";
        show_hidden = false;
      };
    };
  };

  # Keep the old launcher name available in application menus while using Luciole.
  xdg.desktopEntries.pcmanfm = {
    name = "PCManFM";
    genericName = "File Manager";
    comment = "Open files and folders with Luciole";
    exec = "${inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/luciole %U";
    icon = "system-file-manager";
    terminal = false;
    categories = [ "System" "FileManager" ];
  };
}
