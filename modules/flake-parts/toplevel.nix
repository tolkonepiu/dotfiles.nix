# Top-level flake glue to get our configuration working
{
  inputs,
  self,
  ...
}: {
  imports = [
    inputs.nixos-unified.flakeModules.default
    inputs.nixos-unified.flakeModules.autoWire
  ];
  flake.overlays.llm-agents = inputs.llm-agents.overlays.shared-nixpkgs;

  perSystem = {
    self',
    system,
    pkgs,
    ...
  }: {
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfree = true;
      overlays = builtins.attrValues self.overlays;
    };

    checks.nixpkgs-source = assert toString pkgs.path == inputs.nixpkgs.outPath;
    assert pkgs.config.allowUnfree;
    assert builtins.length pkgs.overlays == builtins.length (builtins.attrValues self.overlays);
      pkgs.runCommand "nixpkgs-source" {} "touch $out";

    # Enables 'nix run' to activate.
    packages.default = self'.packages.activate;
  };
}
