{flake, ...}: let
  inherit (flake) inputs;
in {
  imports = [
    inputs.agent-skills.homeManagerModules.default
  ];

  programs.agent-skills = {
    enable = true;
    sources.vercel-skills = {
      path = inputs.vercel-skills;
      subdir = "skills";
    };
    skills.enable = [
      # Vercel Agent Skills
      # See: https://github.com/vercel-labs/agent-skills/
      "composition-patterns"
      "react-best-practices"
      "react-view-transitions"
      "web-design-guidelines"
    ];
    targets.agents.enable = true;
  };
}
