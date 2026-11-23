{ config, lib, ... }:
let
  cfg = config.my_zram_module;
in
{
  options.my_zram_module.enable = lib.mkEnableOption "my zram swap module";

  config = lib.mkIf cfg.enable {

    # Enable Zram
    zramSwap = {
      enable = true;
      algorithm = "lz4";
      memoryPercent = 100;
      priority = 999;
    };
  };
}

