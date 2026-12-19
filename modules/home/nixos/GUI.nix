{ pkgs, ... }:
{
  home.packages = with pkgs; [
    imv
    mpv
  ];

  programs.libreoffice.enable = true;
}
