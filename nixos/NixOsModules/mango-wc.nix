{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.my_wacom_module;
in
{
  options.my_mangowc_module.enable = lib.mkEnableOption "my mango-wc module";
  config = lib.mkIf cfg.enable {
    programs.mango.enable = true;

    environment.systemPackages = with pkgs; [
      foot
      wmenu
      wl-clipboard
      grim
      slurp
      # swaybg

    ];

  };
}

