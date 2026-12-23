{self, ...}: {
  flake.homeModules.git = {
    config,
    osConfig ? null,
    ...
  }: let
    var = if osConfig != null then osConfig.var else config.var;
    username = var.git.username;
    email = var.git.email;
  in {
    programs.git = {
      enable = true;
      settings = {
        user = {
          name = username;
          email = email;
        };
        alias = {
          essa = "push --force";
          co = "checkout";
          fuck = "commit --amend -m";
          c = "commit -m";
          ca = "commit -am";
          forgor = "commit --amend --no-edit";
          graph = "log --all --decorate --graph --oneline";
          oops = "checkout --";
          l = "log";
          r = "rebase";
          s = "status --short";
          ss = "status";
          d = "diff";
          ps = "!git push origin $(git rev-parse --abbrev-ref HEAD)";
          pl = "!git pull origin $(git rev-parse --abbrev-ref HEAD)";
          af = "!git add $(git ls-files -m -o --exclude-standard | sk -m)";
          st = "status";
          br = "branch";
          df = "!git hist | peco | awk '{print $2}' | xargs -I {} git diff {}^ {}";
          hist = "log --pretty=format:\"%Cgreen%h %Creset%cd %Cblue[%cn] %Creset%s%C(yellow)%d%C(reset)\" --graph --date=relative --decorate --all";
          llog = "log --graph --name-status --pretty=format:\"%C(red)%h %C(reset)(%cd) %C(green)%an %Creset%s %C(yellow)%d%Creset\" --date=relative";
          edit-unmerged = "!f() { git ls-files --unmerged | cut -f2 | sort -u ; }; hx `f`";
        };
        init.defaultBranch = "main";
        push.autoSetupRemote = true;
      };
      ignores = [
        ".cache/"
        ".DS_Store"
        ".idea/"
        "*.swp"
        "*.elc"
        "auto-save-list"
        ".direnv/"
        "node_modules"
        "result"
        "result-*"
      ];
    };
  };
}
