{ lib, config, ... }:
let
  paths = [
    ".agents/AGENTS.md"
    ".claude/CLAUDE.md"
    ".codex/AGENTS.md"
    ".config/opencode/AGENTS.md"
    ".fx/AGENTS.md"
    ".gemini/GEMINI.md"
    ".pi/agent/AGENTS.md"
  ];
in
{
  options.prompts = {
    source = lib.mkOption {
      type = lib.types.path;
      description = "Path to the system-level AGENTS.md file to symlink";
    };
  };

  config.home.file = lib.genAttrs paths (_: {
    source = config.prompts.source;
  });
}
