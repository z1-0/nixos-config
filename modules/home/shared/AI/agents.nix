{ inputs, pkgs, ... }:
let
  llm = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.claude-code = {
    enable = true;
    mutableSettings = true;
    package = llm.claude-code;
    settings.attribution = {
      commit = "";
      sessionUrl = false;
    };
  };

  programs.opencode = {
    enable = true;
    mutableSettings = true;
    package = llm.opencode;
  };

  programs.pi-coding-agent = {
    enable = true;
    mutableSettings = true;
    package = llm.pi;
  };

  home.packages = [
    llm.fx
    llm.orca
  ];

  home.shellAliases = {
    oc = "opencode";
    cc = "claude";
  };
}
