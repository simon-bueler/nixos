{
  self,
  inputs,
  ...
}: {
  perSystem = {
    pkgs,
    lib,
    ...
  }: {
    packages = lib.optionalAttrs pkgs.stdenv.isLinux {
      myNoctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
        inherit pkgs; # THIS PART IS VERY IMPORTAINT, I FORGOT IT IN THE VIDEO!!!
        settings = builtins.fromTOML (builtins.readFile ./noctalia.toml);
      };
    };
  };
}
