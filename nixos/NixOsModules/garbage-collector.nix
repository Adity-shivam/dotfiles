{ lib, config, ... }:
let
  cfg = config.my_wacom_module;
in
{
  options.my_nix_gc_module.enable = lib.mkEnableOption "my nix garbage collector module";
  config = lib.mkIf cfg.enable {
    ### Not needed nh comes with a garbage collector
    # Enable Automatic Garbage-Collection
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
  };
}

