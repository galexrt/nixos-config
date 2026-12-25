{ options, pkgs, ... }:

{
  # LD Fix
  programs.nix-ld = {
    enable = true;
    libraries =
      (with pkgs; [
        stdenv.cc.cc.lib
      ])
      ++ options.programs.nix-ld.libraries.default;
  };

  # Automatic GC
  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 10d";
    };

    settings = {
      auto-optimise-store = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      # Allow remote build & push
      trusted-users = [ "atrost" ];
    };
  };

}
