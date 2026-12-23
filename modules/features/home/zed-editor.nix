{
  self,
  ...
}: {
  flake.homeModules.zed-editor = {
    pkgs,
    lib,
    ...
  }: {
    programs.zed-editor = {
      enable = true;
      extensions = [
        "nix"
        "material-icon-theme"
      ];

      userSettings = {
        agent = {
          dock = "right";
          threads_sidebar = {
            position = "right";
          };
        };
        project_panel = {
          dock = "left";
        };
        outline_panel = {
          dock = "left";
        };
        collaboration_panel = {
          dock = "left";
        };
        git_panel = {
          dock = "left";
        };
        agent_servers = {
          "Antigravity" = {
            type = "custom";
            command = lib.getExe pkgs.antigravity-cli;
            args = ["acp" "--process-per-session"];
          };
        };
        ui_font_size = lib.mkForce 14;
        buffer_font_size = lib.mkForce 14;
        theme = lib.mkForce {
          mode = "dark";
          dark = "One Dark";
          light = "One Light";
        };
        icon_theme = lib.mkForce {
          mode = "dark";
          dark = "Material Icon Theme";
          light = "Material Icon Theme";
        };
        soft_wrap = "editor_width";
        node = {
          path = "${pkgs.nodejs}/bin/node";
          npm_path = "${pkgs.nodejs}/bin/npm";
        };
        languages = {
          "Nix" = {
            language_servers = [
              "nil"
              "!nixd"
            ];
          };
        };
        lsp = {
          nil = {
            initialization_options = {
              formatting.command = ["alejandra"];
              nix = {
                flake = {
                  autoArchive = true;
                  autoEvalInputs = false;
                };
              };
            };
          };
        };
      };
    };
  };
}
