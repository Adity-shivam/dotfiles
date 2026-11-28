{
  imports = [
    ./vim.nix
    ./git.nix
    ./packages.nix
    ./wacom_otd_startup.nix
    ./zen-browser.nix
    ./waybar.nix
    ./gsettings.nix
    ./NordVPN.nix
  ];

  myypo.services.nordvpn.enable = true;

}

