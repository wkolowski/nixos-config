{ pkgs, ... }:

{
  # 32-bit graphics support needed by Windows games/Wine.
  hardware.graphics =
  {
    enable = true;
    enable32Bit = true;
  };

  environment.systemPackages = with pkgs;
  [
    # Needed for WoW Forever.
    lutris
    protonup-qt
    winetricks

    heroic
    mangohud     # To display FPS and GPU load.
  ];

  #nixpkgs.config.allowUnfree = true;

  /*
  programs.steam =
  {
    enable = true;

    extraPackages = with pkgs;
    [
      adwaita-icon-theme
    ];
  };
  */
}
