{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.myConfig.printing;
  hplipWithDeskjet1510ScanFix = pkgs.hplipWithPlugin.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      ../patches/hplip-3.26.6-http-buffer-fix.patch
    ];
  });
in
{
  options.myConfig.printing = {
    enable = lib.mkEnableOption "printing and scanning support";
    officejetPro7730.enable = lib.mkEnableOption "the network HP OfficeJet Pro 7730";
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.officejetPro7730.enable {
      hardware.printers.ensurePrinters = [
        {
          name = "OfficeJet_Pro_7730";
          deviceUri = "hp:/net/OfficeJet_Pro_7730_series?ip=172.16.8.15";
          model = "HP/hp-officejet_pro_7730_series.ppd.gz";
        }
      ];
    })
    (lib.mkIf cfg.enable {
      hardware.sane = {
        enable = true;
        extraBackends = [ hplipWithDeskjet1510ScanFix ];
      };

      services = {
        printing = {
          enable = true;
          drivers = [ hplipWithDeskjet1510ScanFix ];
        };
        avahi = {
          enable = true;
          nssmdns4 = true;
          openFirewall = true;
        };
      };
    })
  ];
}
