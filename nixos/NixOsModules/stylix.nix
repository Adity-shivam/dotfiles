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
  options.my_stylix_module.enable = lib.mkEnableOption "my stylix module";
  config = lib.mkIf cfg.enable {
    stylix.enable = true;

    stylix.base16Scheme = "${pkgs.base16-schemes}/share/themes/solarized-dark.yaml";

    stylix.image = ../EmbeddedDots/solar.png;
  };
}

