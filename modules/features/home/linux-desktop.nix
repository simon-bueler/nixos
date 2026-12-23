{self, ...}: {
  flake.homeModules.linuxDesktop = {pkgs, ...}: {
    stylix.enableReleaseChecks = false;
    stylix.targets.river.enable = false;

    imports = [
      self.homeModules.nvim
      self.homeModules.git
      self.homeModules.shell
      self.homeModules.yazi
      self.homeModules.kitty
      self.homeModules.imv
      self.homeModules.mime
      self.homeModules.mpv
      self.homeModules.zen-browser
      self.homeModules.zed-editor
      self.homeModules.vis
      self.homeModules.syncthing
      self.homeModules.zathura
      self.homeModules.thunar
      self.homeModules.udiskie
    ];

    home = {
      stateVersion = "24.05";

      packages = with pkgs; [
        vesktop
        feishin
        element-desktop
        freefilesync
        localsend
        calibre
        #hakuneko
        kcc
        alejandra
        antigravity-cli
        terraform
        talosctl
        talhelper
        sops
        age
        omnictl
        zip
        unzip
        optipng
        pfetch
        pandoc
        btop
        mosh
        spotdl
        deno
        mediainfo
        moonlight-qt
        streamcontroller
        peaclock
        cbonsai
        pipes
        cmatrix
        cava
        firefox
      ];

      file.".face.icon".source = ../../hosts/nixSer4/profile_picture.jpeg;
    };

    programs.home-manager.enable = true;
  };
}
