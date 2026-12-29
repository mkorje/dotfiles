{ pkgs, ... }:

{
  projectRootFile = "flake.nix";
  settings.global.excludes = [
    "LICENSE.txt"
    "**/secrets.yaml"
  ];

  programs.typos = {
    enable = true;
    hidden = true;
    configFile = toString (
      (pkgs.formats.toml { }).generate "typos.toml" {
        default = {
          extend-words.cpy = "cpy";
          extend-ignore-re = [ "age1(tag)?pq1[a-z0-9]+" ];
        };
      }
    );
  };

  programs.rumdl-check.enable = true;
  settings.formatter.rumdl-check.options = [
    "--no-cache"
    "--disable"
    "MD013"
    "--unfixable"
    "MD001,MD014,MD025,MD026,MD040"
  ];

  programs.nixfmt = {
    enable = true;
    strict = true;
    priority = 1;
  };
  programs.deadnix.enable = true;
  programs.statix.enable = true;
  programs.nixf-diagnose.enable = true;
  programs.flake-edit.enable = true;

  programs.shellcheck.enable = true;
  programs.shfmt.enable = true;

  programs.prettier = {
    enable = true;
    includes = [
      "*.yaml"
      "*.yml"
    ];
  };
  programs.yamllint = {
    enable = true;
    settings = {
      extends = "default";
      rules = {
        anchors.forbid-unused-anchors = true;
        braces.max-spaces-inside = 1;
        comments.min-spaces-from-content = 1;
        document-start = "disable";
        line-length = "disable";
        truthy.check-keys = false;
      };
    };
  };
  settings.formatter.yamllint.options = [ "--strict" ];
  programs.actionlint.enable = true;
  programs.zizmor.enable = true;

  programs.oxipng.enable = true;
}
