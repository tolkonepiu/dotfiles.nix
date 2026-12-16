{
  config,
  lib,
  pkgs,
  ...
}: {
  home.packages = lib.optionals pkgs.stdenv.hostPlatform.isLinux [pkgs.llm-agents.paseo];

  systemd.user = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    startServices = true;
    services.paseo = {
      Unit.Description = "Paseo daemon";
      Install.WantedBy = ["default.target"];
      Service = {
        ExecStart = "${pkgs.llm-agents.paseo}/bin/paseo daemon run";
        WorkingDirectory = config.home.homeDirectory;
        Environment = ["PATH=${config.home.profileDirectory}/bin:/run/current-system/sw/bin:/nix/var/nix/profiles/default/bin"];
        Restart = "on-failure";
        RestartSec = 5;
      };
    };
  };
}
