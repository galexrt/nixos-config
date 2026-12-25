{ inputs, pkgs, ... }:

{
  imports = [ inputs.luciole.homeModules.default ];

  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        chooser_directories_first = true;
        chooser_hidden_last = false;
        chooser_sort_by = "modified";
        chooser_sort_descending = false;

        activation_mode = "single_click";
        directories_first = true;
        hidden_last = false;
        sort_by = "modified";
        sort_descending = false;
        typing_mode = "filter";
        view_mode = "miller";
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
    categories = [
      "System"
      "FileManager"
    ];
  };
}
