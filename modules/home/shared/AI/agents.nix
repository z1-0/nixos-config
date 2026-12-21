{
  programs = {
    claude-code = {
      enable = true;
      mutableSettings = true;
    };
    opencode = {
      enable = true;
      mutableSettings = true;
    };
    pi-coding-agent = {
      enable = true;
      mutableSettings = true;
    };
  };

  home.shellAliases."oc" = "opencode";
}
