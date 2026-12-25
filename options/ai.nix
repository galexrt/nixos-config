{
  config,
  lib,
  nixpkgs-master,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.ai;
in
{
  options.myConfig.ai = {
    local.enable = lib.mkEnableOption "local AI services";
    tools.enable = lib.mkEnableOption "AI command-line tools";
    amdTools.enable = lib.mkEnableOption "AMD GPU and ROCm tools";
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.local.enable {
      services.ollama.enable = true;
    })
    (lib.mkIf cfg.tools.enable {
      environment.systemPackages = [ nixpkgs-master.opencode ];
    })
    (lib.mkIf cfg.amdTools.enable {
      environment.systemPackages = [ pkgs.lact ];
      home-manager.users.atrost.home.packages = with pkgs; [
        amdgpu_top
        rocmPackages.rocm-runtime
        rocmPackages.rocminfo
      ];
    })
  ];
}
