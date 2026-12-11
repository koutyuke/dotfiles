{ inputs, ... }:
{
  imports = [
    inputs.agent-skills.homeManagerModules.default
  ];

  # 業務環境では個人 Skill 以外を入れられないため、共通には koutyuke-skills だけを置く。
  # 外部 Skill はホストごとの users/koutyuke/programs/agent-skills.nix で追加する。
  programs.agent-skills = {
    enable = true;

    sources = {
      koutyuke = {
        input = "koutyuke-skills";
        subdir = "skills";
        filter.maxDepth = 1;
      };
    };

    skills.enable = [
      "agent-team"
      "drill-me"
      "i-cant-decide"
      "the-diagram"
      "the-japanese"
      "the-ui-animation"
      "the-ui-design"
      "the-worktree"
    ];

    targets = {
      agents.enable = true;
      claude.enable = true;
    };
  };
}
