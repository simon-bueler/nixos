{
  inputs,
  ...
}: let
  stylixBase = {pkgs, ...}: {
    stylix = {
      enable = true;
      enableReleaseChecks = false;
      base16Scheme = {
        base00 = "0b0b0b";
        base01 = "1b1b1b";
        base02 = "2b2b2b";
        base03 = "45475a";
        base04 = "585b70";
        base05 = "fcfcfc";
        base06 = "f5e0dc";
        base07 = "b4befe";
        base08 = "f38ba8";
        base09 = "fab387";
        base0A = "f9e2af";
        base0B = "a6e3a1";
        base0C = "94e2d5";
        base0D = "A594FD";
        base0E = "cba6f7";
        base0F = "f2cdcd";
      };

      fonts = {
        monospace = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font";
        };
        sansSerif = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font";
        };
        serif = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font";
        };
        emoji = {
          package = pkgs.noto-fonts-color-emoji;
          name = "Noto Color Emoji";
        };
        sizes = {
          applications = 13;
          desktop = 13;
          popups = 13;
          terminal = 13;
        };
      };

      polarity = "dark";
      image = ./wallpaper.png;
    };
  };
in {
  flake.nixosModules.theme = {pkgs, ...}: {
    imports = [
      inputs.stylix.nixosModules.stylix
      stylixBase
    ];

    stylix.cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;
    };
  };

  flake.darwinModules.theme = {
    imports = [
      inputs.stylix.darwinModules.stylix
      stylixBase
    ];
  };

  flake.homeModules.theme = {pkgs, ...}: {
    imports = [
      inputs.stylix.homeModules.stylix
      stylixBase
    ];

    stylix.cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
      size = 24;
    };
  };
}
