{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.niri = {
    pkgs,
    lib,
    ...
  }: {
    programs.niri = {
      enable = true;
      package = self.packages.${pkgs.stdenv.hostPlatform.system}.myNiri;
    };
  };

  perSystem = {
    pkgs,
    lib,
    self',
    ...
  }: {
    packages = lib.optionalAttrs pkgs.stdenv.isLinux {
      myNiri = inputs.wrapper-modules.wrappers.niri.wrap {
        inherit pkgs; # THIS PART IS VERY IMPORTAINT, I FORGOT IT IN THE VIDEO!!!
        settings = {
          spawn-at-startup = [
            (lib.getExe self'.packages.myNoctalia)
            "dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
            "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1"
          ];

          xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;

          input = {
            keyboard.xkb.layout = "ch";
            mouse = {
              accel-profile = "flat";
            };
          };

          layout.gaps = 5;

          hotkey-overlay = {
            "skip-at-startup" = [];
          };

          binds = {
            "Mod+Return".spawn-sh = lib.getExe pkgs.kitty;
            "Mod+Q".close-window = _: {};
            "Mod+Space".spawn-sh = "${lib.getExe self'.packages.myNoctalia} msg panel-toggle launcher";
            "Mod+F".maximize-column = _: {};
            "Mod+G".fullscreen-window = _: {};
            "Mod+Shift+F".toggle-window-floating = _: {};
            "Mod+C".center-column = _: {};

            "Mod+Left".focus-column-left = _: {};
            "Mod+Right".focus-column-right = _: {};
            "Mod+Up".focus-window-up = _: {};
            "Mod+Down".focus-window-down = _: {};

            "Mod+Shift+Left".move-column-left = _: {};
            "Mod+Shift+Right".move-column-right = _: {};
            "Mod+Shift+Up".move-window-up = _: {};
            "Mod+Shift+Down".move-window-down = _: {};

            "Mod+Ctrl+Left".set-column-width = "-5%";
            "Mod+Ctrl+Right".set-column-width = "+5%";
            "Mod+Ctrl+Down".set-window-height = "-5%";
            "Mod+Ctrl+Up".set-window-height = "+5%";

            "Mod+WheelScrollDown".focus-column-right = _: {};
            "Mod+WheelScrollUp".focus-column-left = _: {};
            "Mod+Ctrl+WheelScrollDown".focus-workspace-down = _: {};
            "Mod+Ctrl+WheelScrollUp".focus-workspace-up = _: {};

            "Mod+1".focus-workspace = "w0";
            "Mod+2".focus-workspace = "w1";
            "Mod+3".focus-workspace = "w2";
            "Mod+4".focus-workspace = "w3";
            "Mod+5".focus-workspace = "w4";
            "Mod+6".focus-workspace = "w5";
            "Mod+7".focus-workspace = "w6";
            "Mod+8".focus-workspace = "w7";
            "Mod+9".focus-workspace = "w8";
            "Mod+0".focus-workspace = "w9";

            "Mod+Shift+1".move-column-to-workspace = "w0";
            "Mod+Shift+2".move-column-to-workspace = "w1";
            "Mod+Shift+3".move-column-to-workspace = "w2";
            "Mod+Shift+4".move-column-to-workspace = "w3";
            "Mod+Shift+5".move-column-to-workspace = "w4";
            "Mod+Shift+6".move-column-to-workspace = "w5";
            "Mod+Shift+7".move-column-to-workspace = "w6";
            "Mod+Shift+8".move-column-to-workspace = "w7";
            "Mod+Shift+9".move-column-to-workspace = "w8";
            "Mod+Shift+0".move-column-to-workspace = "w9";
          };
          workspaces = let
            settings = {layout.gaps = 5;};
          in {
            "w0" = settings;
            "w1" = settings;
            "w2" = settings;
            "w3" = settings;
            "w4" = settings;
            "w5" = settings;
            "w6" = settings;
            "w7" = settings;
            "w8" = settings;
            "w9" = settings;
          };
        };
      };
    };
  };
}
