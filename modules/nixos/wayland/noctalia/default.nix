{ inputs, lib, ... }:
let
  username = inputs.self.lib.srcTree.data.profile.content.name;
  baseSettings = lib.importTOML ./config.toml;
  # Leaf-level defaults let Stylix override single keys without replacing whole TOML tables.
  defaultSettings = lib.mapAttrsRecursive (_: value: lib.mkDefault value) baseSettings;
in
{
  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  home-manager.users.${username}.programs.noctalia = {
    enable = true;

    settings = defaultSettings // {
      plugins = {
        enabled = [
          "noctalia/notes"
          "samxu29/umbriel-scratchpad"
        ];
        auto_update = "none";
        source = [
          {
            name = "official";
            kind = "path";
            location = "${inputs.noctalia-official-plugins}";
            enabled = true;
          }
          {
            name = "community";
            kind = "path";
            location = "${inputs.noctalia-community-plugins}";
            enabled = true;
          }
        ];
      };

      plugin_settings."noctalia/notes" = {
        notes_dir = "~/Documents/Notes";
        extension = "md";
        watch = true;
      };
    };
  };
}
