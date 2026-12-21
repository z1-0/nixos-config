{ inputs, pkgs, ... }:
let
  llm = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
in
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
      { src = llm.agent-browser + "/share/agent-browser/skills/agent-browser"; }
      { src = llm.agent-browser + "/share/agent-browser/skill-data/core"; }
      { src = inputs.zskills; }
    ];
  };

  home.packages = [
    llm.agent-browser
    llm.rtk
    llm.skills
  ];
}
