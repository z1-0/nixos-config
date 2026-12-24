{ config, ... }:
{
  programs.nh = {
    enable = true;
    flake = "${config.home.homeDirectory}/Projects/nixos-config";

    clean = {
      enable = true;
      extraArgs = "--keep-since 7d --keep 3";
    };
  };
}
