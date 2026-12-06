{ pkgs, ... }:
{
  home.packages = builtins.attrValues {
    inherit (pkgs.llm-agents)
      reasonix
      omp
      antigravity-hub
      antigravity-cli
      ;
  };

  programs.agent-skills = {
    enable = true;
    sources = {
      humanizer.input = "humanizer";
      humanizer-zh.input = "humanizer-zh";
      awesome-copilot = {
        input = "awesome-copilot";
        subdir = "skills";
      };
      jujutsu-workflow-skill = {
        input = "jujutsu-workflow-skill";
        subdir = "skills";
      };
    };

    skills.enable = [
      "humanizer"
      "humanizer-zh"
      "lean-comments"
      "jujutsu-workflow"
    ];

    targets.agents.enable = true;
  };
}
