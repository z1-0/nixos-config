{ inputs, pkgs, ... }:
let
  inherit (pkgs.stdenv.hostPlatform) system;
in
{
  home.packages = with pkgs; [
    inputs.magpie.packages.${system}.default
    imv
    mpv
    telegram-desktop
    wechat
  ];

  programs.libreoffice.enable = true;
}
