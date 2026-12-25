{ config, pkgs, ... }:

{
  # Development Tools
  programs.go = {
    enable = true;
    package = pkgs.go_1_27;
    env = {
      GOPATH = "${config.home.homeDirectory}/Projects/go";
    };
  };

  programs.vim = {
    enable = true;
    settings = {
      history = 1000;
    };
    defaultEditor = true;
  };

  programs.direnv = {
    enable = true;

    enableBashIntegration = true;
    enableZshIntegration = true;

    config = {
      global = {
        hide_env_diff = true;
      };
    };

    nix-direnv = {
      enable = true;
    };
  };
}
