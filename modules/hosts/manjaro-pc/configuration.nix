{self, ...}: {
  flake.homeModules.manjaroPcConfiguration = {
    config,
    ...
  }: {
    imports = [
      self.homeModules.coreOptions
      self.homeModules.theme
      self.homeModules.fonts
      self.homeModules.niri
      self.homeModules.noctalia
      self.homeModules.linuxDesktop
    ];

    var = {
      hostname = "manjaro-pc";
      username = "simon";
      configDirectory = "/home/simon/projects/nixos";

      keyboardLayout = "ch";
      consoleLayout = "sg";

      location = "Luzern";
      timeZone = "Europe/Zurich";
      defaultLocale = "de_CH.UTF-8";
      extraLocale = "en_US.UTF-8";

      git = {
        username = "simon-bueler";
        email = "simon.bueeler@icloud.com";
      };

      theme = {
        rounding = 15;
        gaps-in = 3;
        gaps-out = 6;
        active-opacity = 1;
        inactive-opacity = 0.8;
        blur = true;
        border-size = 1;
        animation-speed = "fast";
      };
    };

    targets.genericLinux.enable = true;

    home = {
      username = config.var.username;
      homeDirectory = "/home/${config.var.username}";
      enableNixpkgsReleaseCheck = false;
    };

    xdg.configFile."nix/nix.conf".text = ''
      experimental-features = nix-command flakes
    '';
  };
}
