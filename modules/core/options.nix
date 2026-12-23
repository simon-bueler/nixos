{
  lib,
  moduleLocation,
  ...
}: let
  coreOptions = {
    options = {
      var = lib.mkOption {
        type = lib.types.attrs;
        default = {};
      };
    };
  };
in {
  options.flake = {
    darwinModules = lib.mkOption {
      type = lib.types.lazyAttrsOf lib.types.deferredModule;
      default = {};
      apply = lib.mapAttrs (k: v: {
        _class = "darwin";
        _file = "${toString moduleLocation}#darwinModules.${k}";
        imports = [v];
      });
    };
    homeModules = lib.mkOption {
      type = lib.types.lazyAttrsOf lib.types.unspecified;
      default = {};
    };
    homeConfigurations = lib.mkOption {
      type = lib.types.lazyAttrsOf lib.types.unspecified;
      default = {};
    };
    darwinConfigurations = lib.mkOption {
      type = lib.types.lazyAttrsOf lib.types.unspecified;
      default = {};
    };
    diskoConfigurations = lib.mkOption {
      type = lib.types.lazyAttrsOf lib.types.unspecified;
      default = {};
    };
  };

  config.flake = {
    nixosModules.coreOptions = coreOptions;
    darwinModules.coreOptions = coreOptions;
    homeModules.coreOptions = coreOptions;
  };
}
