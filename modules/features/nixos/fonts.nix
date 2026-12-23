{...}: {
  flake.nixosModules.fonts = {pkgs, ...}: {
    fonts = {
      packages = with pkgs; [
        roboto
        work-sans
        comic-neue
        source-sans
        comfortaa
        inter
        lato
        lexend
        jost
        dejavu_fonts
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-color-emoji
        nerd-fonts.fira-code
        nerd-fonts.jetbrains-mono
        nerd-fonts.meslo-lg
        openmoji-color
        twemoji-color-font
      ];

      enableDefaultPackages = false;

      fontconfig = {
        defaultFonts = {
          monospace = ["FiraCode Nerd Font Mono" "Noto Color Emoji"];
          sansSerif = ["JetBrainsMono Nerd Font" "Noto Color Emoji"];
          serif = ["JetBrainsMono Nerd Font" "Noto Color Emoji"];
          emoji = ["Noto Color Emoji"];
        };
      };
    };
  };
}
