{
  config,
  inputs,
  pkgs,
  ...
}:
let
  username = inputs.self.lib.srcTree.data.profile.content.name;
  home = config.users.users.${username}.home;

  umbrielPkg = config.programs.umbriel.package;

  configFile = pkgs.replaceVars ./config.toml {
    borderEffect = "${umbrielPkg}/share/umbriel/effects/border/pulse/effect.toml";
    cursorEffect = "${umbrielPkg}/share/umbriel/effects/cursor/trail/effect.toml";
  };
in
{
  programs.umbriel.enable = true;

  systemd.user.tmpfiles.users.${username}.rules = [
    "L+ '${home}/.config/umbriel/config.toml' - - - - ${configFile}"
  ];
}
