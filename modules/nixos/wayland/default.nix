{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    wl-clipboard
    luciole
  ];

  services.gvfs.enable = true;
  services.oo7.enable = true;
}
