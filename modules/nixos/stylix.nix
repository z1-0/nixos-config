{
  inputs,
  pkgs,
  ...
}:
{
  imports = [ inputs.stylix.nixosModules.default ];

  stylix = {
    enable = true;
    overlays.enable = false;

    base16Scheme = "${pkgs.base16-schemes}/share/themes/tokyo-night-moon.yaml";
    polarity = "dark";

    cursor = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 24;
    };

    fonts = {
      emoji = {
        name = "Noto Color Emoji";
        package = pkgs.noto-fonts-color-emoji;
      };

      monospace = {
        name = "Maple Mono Normal NF CN";
        package = pkgs.maple-mono.Normal-NF-CN;
      };

      sansSerif = {
        name = "LXGW WenKai Screen";
        package = pkgs.lxgw-wenkai-screen;
      };

      serif = {
        name = "LXGW WenKai Screen";
        package = pkgs.lxgw-wenkai-screen;
      };

      sizes = {
        applications = 13;
        desktop = 11;
        popups = 11;
        terminal = 13;
      };
    };

    icons = {
      enable = true;

      dark = "Papirus-Dark";
      light = "Papirus-Light";
      package = pkgs.papirus-icon-theme;
    };

    opacity = {
      applications = 1.0;
      desktop = 0.85;
      popups = 0.9;
      terminal = 0.9;
    };

    targets = {
      console.enable = true;
      gnome.enable = false;
    };
  };
}
