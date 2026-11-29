{
  programs.opencode = {
    enable = true;
    mutableSettings = true;
    cli.attention.notifications = true;
  };

  home.shellAliases."oc" = "opencode";
}
