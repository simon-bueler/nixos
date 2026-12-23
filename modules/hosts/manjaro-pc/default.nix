{
  self,
  inputs,
  ...
}: {
  flake.homeConfigurations.manjaro-pc = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = import inputs.nixpkgs {
      system = "x86_64-linux";
      config.allowUnfree = true;
    };
    extraSpecialArgs = {inherit inputs self;};
    modules = [
      self.homeModules.manjaroPcConfiguration
    ];
  };
}
