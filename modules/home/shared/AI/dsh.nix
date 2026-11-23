{ pkgs, ... }:
{
  home = {
    packages = [
      pkgs.deepseek-harness
    ];
    # shellAliases."oc" = "opencode";
  };
}
