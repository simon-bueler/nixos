{
  self,
  inputs,
  ...
}: {
  flake.homeModules.noctalia = {
    pkgs,
    config,
    ...
  }: let
    baseSettings = builtins.fromTOML (builtins.readFile ./noctalia.toml);
    tomlFormat = pkgs.formats.toml {};
    wallpaperDir = pkgs.runCommand "noctalia-wallpapers" {} ''
      mkdir -p $out
      cp ${../hosts/nixSer4/wallpaper.png} $out/wallpaper.png
      cp ${../theme/wallpaper.png} $out/theme-wallpaper.png
    '';
    wallpaperPath = "${wallpaperDir}/wallpaper.png";
    settings =
      baseSettings
      // {
        shell = (baseSettings.shell or {}) // {
          avatar_path = "${config.home.homeDirectory}/.face.icon";
        };
        wallpaper = {
          directory = "${wallpaperDir}";
          default = {path = wallpaperPath;};
          last = {path = wallpaperPath;};
          monitors = {
            "DP-1" = {path = wallpaperPath;};
          };
        };
      };
  in {
    xdg.configFile."noctalia/settings.toml".source =
      tomlFormat.generate "noctalia-settings.toml" settings;
  };

  perSystem = {
    pkgs,
    lib,
    ...
  }: {
    packages = lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
      myNoctalia = inputs.wrapper-modules.wrappers.noctalia.wrap {
        inherit pkgs; # THIS PART IS VERY IMPORTAINT, I FORGOT IT IN THE VIDEO!!!
        settings = builtins.fromTOML (builtins.readFile ./noctalia.toml);
      };
    };
  };
}
