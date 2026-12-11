{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.myypo.services.nordvpn.enable = lib.mkEnableOption "NordVPN using OpenVPN";

  config = lib.mkIf config.myypo.services.nordvpn.enable {
    home.packages = with pkgs; [
      openvpn
    ];

    # home.shellAliases = {
    #   vpn = "sudo ${pkgs.openvpn}/bin/openvpn --config ${config.home.homeDirectory}/Projects/NordVPN/at204.nordvpn.com.udp_2.6.ovpn --auth-user-pass ${config.home.homeDirectory}/Projects/NordVPN/nord-creds.txt";
    # };

  };
}

