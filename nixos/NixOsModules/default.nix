{
  imports = [
    ./audio.nix
    ./bluetooth.nix
    ./boot.nix

    ./cosmic.nix
    ./mango-wc.nix
    ./niri.nix

    ./fstrim.nix
    ./gaming.nix
    # ./garbage-collector.nix
    ./kb-layout.nix
    ./kernel.nix

    ./login-manager.nix

    ./network.nix
    ./nix-helper.nix
    ./nixvim/nixvim.nix
    # ./nvf.nix
    ./packages.nix
    ./printing.nix

    ./quartus.nix

    # ./stylix.nix
    ./time-zone.nix
    ./users.nix
    ./virtualisation.nix
    ./wacom.nix

    ./XDG.nix

    ./zram.nix
    ./zsh.nix
  ];

  # my_nixvim_module.enable = true;
  my_cosmic_module.enable = false;
  my_gaming_module.enable = true;
  # my_nix_gc_module.enable = false;
  my_mangowc_module.enable = false;
  my_niri_module.enable = true;
  my_nh_module.enable = true;
  my_printing_module.enable = false;
  my_quartus_module.enable = true;
  # my_stylix_module.enable = false;
  my_wacom_module.enable = true;
  my_zram_module.enable = true;
  my_zsh_module.enable = true;

}

