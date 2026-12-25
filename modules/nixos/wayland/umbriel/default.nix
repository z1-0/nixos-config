{
  config,
  inputs,
  pkgs,
  ...
}:
let
  username = inputs.self.lib.srcTree.data.profile.content.name;
  home = config.users.users.${username}.home;

  palette = config.lib.stylix.colors.withHashtag;

  keybindsFile = pkgs.writeText "keybinds.toml" (builtins.readFile ./keybinds.toml);

  umbrielPkg = config.programs.umbriel.package;

  configFile = pkgs.replaceVars ./config.toml {
    inherit keybindsFile;
    borderEffect = "${umbrielPkg}/share/umbriel/effects/border/pulse/effect.toml";
    cursorEffect = "${umbrielPkg}/share/umbriel/effects/cursor/trail/effect.toml";
    inherit (palette)
      base00
      base01
      base03
      base04
      base05
      base09
      base0B
      base0D
      ;
  };
in
{
  programs.umbriel.enable = true;

  systemd.user.tmpfiles.users.${username}.rules = [
    "L+ '${home}/.config/umbriel/config.toml' - - - - ${configFile}"
  ];
}
