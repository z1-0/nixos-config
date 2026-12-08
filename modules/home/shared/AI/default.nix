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
    ];
  };

  home = {
    packages = with pkgs; [
      agent-browser
      bubblewrap
      rtk
      skills
    ];

    file.".agents/skills/agent-browser".source = "${pkgs.agent-browser}/skills/agent-browser";
  };
}
