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

  options.my_wacom_module.enable = lib.mkEnableOption "my wacom module";

  config = lib.mkIf cfg.enable {
    # Enable Wacom Tablet
    # services.xserver.wacom.enable = true;
    hardware.opentabletdriver.enable = true;
    hardware.opentabletdriver.daemon.enable = true;

    systemd.user.services.otd-daemon.enable = true;
    systemd.user.services.opentabletdriver.enable = true;
    # Enable extra vendor Drivers
    boot.initrd.unl0kr.allowVendorDrivers = true;

    # kdePackages.wacomtablet # add to packages
  };
}

