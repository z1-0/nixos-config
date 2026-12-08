{ inputs, pkgs, ... }:
let
  inherit (pkgs.stdenv.hostPlatform) system;
in
{
  home.packages = with pkgs; [
    inputs.magpie.packages.${system}.default
    telegram-desktop
    wechat
  ];

  programs.libreoffice.enable = true;
}
