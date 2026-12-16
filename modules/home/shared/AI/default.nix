{ inputs, pkgs, ... }:
{
  imports = [
    inputs.self.lib.srcTree.data.modules.prompts.content
    inputs.skills.homeModules.default
  ];

  prompts.source = ./AGENTS.md;

  skills = {
    enable = true;
    enableAgentSymlinks = true;
    install = [
      "blader/humanizer"
      "dietrichgebert/ponytail"
      "juliusbrussee/caveman"
      "leonxlnx/taste-skill"
      "mattpocock/skills"
      "mrgediao/shuorenhua"
      "vercel-labs/skills"
      { src = inputs.zskills; }
      { src = pkgs.agent-browser + "/skills/agent-browser"; }
      { src = pkgs.agent-browser + "/skill-data/core"; }
    ];
  };

  home.packages = with pkgs; [
    t3code
    orca
    agent-browser
    bubblewrap
    rtk
    skills
  ];

  home.file = {
    ".agent-browser/config.json".text = builtins.toJSON {
      engine = "firefox";
      executablePath = "${pkgs.firefox}/bin/firefox";
    };
  };

}
