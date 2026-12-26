{
  config,
  lib,
  nixos-unstable,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.development;
in
{
  options.myConfig.development = {
    enable = lib.mkEnableOption "development tools";
    kubernetes.enable = lib.mkEnableOption "Kubernetes tools";
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.enable {
      home-manager.users.atrost = {
        imports = [ ../users/apps/dev_tools.nix ];
        home.packages = with pkgs; [
          ansible
          gcc
          gh
          git-crypt
          graphviz
          hugo
          imhex
          lua
          mysql84
          nixd
          nixfmt
          nodejs_24
          python314
          python314Packages.pip
          python314Packages.requests
          rustup
          s5cmd
          talosctl
          temurin-bin
          terraform
          terragrunt
        ];
      };
    })

    (lib.mkIf cfg.kubernetes.enable {
      programs.kubeswitch.enable = true;
      home-manager.users.atrost.programs = {
        bash.shellAliases.kubectl = "kubecolor";
        zsh.shellAliases.kubectl = "kubecolor";
        # Fix issues with the kubectl completion probably caused by the kubecolor alias
        zsh.initContent = lib.mkAfter ''
          compdef _kubectl kubecolor
        '';
      };
      home-manager.users.atrost.home.packages = with pkgs; [
        kind
        krew
        kubectl
        kubernetes-helm
        kubeseal
        # Workaround for duplicate kubectl: <https://github.com/NixOS/nixpkgs/pull/555289>
        (lib.lowPrio pkgs.minikube)
        kubecolor
        kubelogin-oidc
        stern
      ];
    })
  ];
}
