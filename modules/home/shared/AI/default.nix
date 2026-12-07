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
      bubblewrap
      playwright-driver.browsers
      rtk
      skills
    ];

    sessionVariables = {
      PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright-driver.browsers}";
      PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = "true";
    };
  };
}
