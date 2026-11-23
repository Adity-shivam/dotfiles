# {
#   # Enable CUPS to print documents
#   services.printing = {
#     enable = true;
#     # drivers = [ pkgs.gutenprint ];
#   };

# }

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
  options.my_printing_module.enable = lib.mkEnableOption "my printing module";
  config = lib.mkIf cfg.enable {
    services.printing = {
      enable = true;
      drivers = [ pkgs.cups-filters ]; # Add extra drivers if required
    };

    # For network printer discovery (IPP Everywhere / AirPrint)
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    environment.systemPackages = with pkgs; [
      system-config-printer
    ];
  };
}

