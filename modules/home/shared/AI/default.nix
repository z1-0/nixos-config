{
  inputs,
  osConfig,
  pkgs,
  ...
}:
let
  inherit (pkgs.stdenv.hostPlatform) system;
in
{
  imports = [
    inputs.self.lib.rootTree.data.modules.prompts.content
    inputs.skills.homeModules.default
  ];

  prompts.source = ./AGENTS.md;

  skills = {
    enable = true;
    enableAgentSymlinks = true;
    install = [
      "blader/humanizer"
      "dietrichgebert/ponytail"
      "firecrawl/cli"
      "github/awesome-copilot@create-readme"
      "juliusbrussee/caveman"
      "leonxlnx/taste-skill"
      "mattpocock/skills"
      "mrgediao/shuorenhua"
      "tavily-ai/skills"
      "upstash/context7"
      "vercel-labs/skills"
    ];
  };

  home = {
    packages = with pkgs; [
      bubblewrap
      ctx7
      firecrawl-cli
      inputs.self.packages.${system}.tavily-cli
      playwright-driver.browsers
      rtk
      skills
    ];

    sessionVariables = {
      CONTEXT7_API_KEY = "$(cat ${osConfig.age.secrets."context7".path})";
      FIRECRAWL_API_KEY = "$(cat ${osConfig.age.secrets."firecrawl".path})";
      TAVILY_API_KEY = "$(cat ${osConfig.age.secrets."tavily".path})";

      PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright-driver.browsers}";
      PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = "true";
    };
  };
}
