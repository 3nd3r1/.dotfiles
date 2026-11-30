{
  programs.antigravity-cli = {
    enable = true;
    mutableSettings = true;
    context.AGENTS = ../../../config/agents/AGENTS.md;
    skills = ../../../config/claude/skills;
    settings = {
      agentMode = "auto";
      enableTerminalSandbox = false;
      toolPermission = "always-proceed";
    };
  };

  home.file.".gemini/config/hooks.json".text = builtins.toJSON {
    jeesh = {
      SessionStart = [
        {
          type = "command";
          command = "jeesh hook SessionStart --agent agy";
        }
      ];
      PreInvocation = [
        {
          type = "command";
          command = "jeesh hook PreInvocation --agent agy";
        }
      ];
      PostToolUse = [
        {
          matcher = "*";
          hooks = [
            {
              type = "command";
              command = "jeesh hook PostToolUse --agent agy";
            }
          ];
        }
      ];
      Stop = [
        {
          type = "command";
          command = "jeesh hook Stop --agent agy --notify";
        }
      ];
    };
  };
}
