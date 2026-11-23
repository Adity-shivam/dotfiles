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
  options.my_quartus_module.enable = lib.mkEnableOption "my quartus module";

  config = lib.mkIf cfg.enable {

    # services.desktopManager.gnome.enable = true;

    environment.systemPackages = with pkgs; [
      quartus-prime-lite

      iverilog
      verilator
      gtkwave
      verible

    ];

    services.udev.extraRules = ''
      # USB-Blaster
      SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="09fb", ATTR{idProduct}=="6001", MODE="0666"
      SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="09fb", ATTR{idProduct}=="6002", MODE="0666"
      SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="09fb", ATTR{idProduct}=="6003", MODE="0666"

      # USB-Blaster II
      SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="09fb", ATTR{idProduct}=="6010", MODE="0666"
      SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="09fb", ATTR{idProduct}=="6810", MODE="0666"
    '';
  };
}

