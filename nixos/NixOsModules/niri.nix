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
  options.my_niri_module.enable = lib.mkEnableOption "my niri module";
  config = lib.mkIf cfg.enable {
    programs.niri.enable = true;

    environment.systemPackages = with pkgs; [
      niri
      xwayland-satellite

      foot
      fuzzel
      waybar

      # mako
      swaynotificationcenter

      wl-clipboard
      grim
      slurp
      swaybg

      swaylock-effects
      awww
      waypaper

      playerctl
      brightnessctl
      pavucontrol
    ];

  };
}

