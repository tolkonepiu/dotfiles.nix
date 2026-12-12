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
    ...
  }: {
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfree = true;
      overlays = builtins.attrValues self.overlays;
    };

    # Enables 'nix run' to activate.
    packages.default = self'.packages.activate;
  };
}
