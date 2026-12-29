{ pkgs, ... }:

{
  home.packages = with pkgs; [ gnome-text-editor ];

  programs.helix = {
    enable = true;
    defaultEditor = true;
    settings = {
      editor = {
        text-width = 80;
        soft-wrap = {
          enable = true;
          #max-wrap = 25; # increase value to reduce forced mid-word wrapping
          #max-indent-retain = 0;
          wrap-indicator = ""; # set wrap-indicator to "" to hide it
        };
      };
    };
    extraPackages = with pkgs; [
      asm-lsp
      bash-language-server
      llvmPackages_latest.clang-tools
      # cmake-language-server
      fish-lsp
      google-java-format
      harper
      jdt-language-server
      llvmPackages_latest.lldb
      marksman
      nil
      nixd
      nixfmt
      prettier
      vscode-json-languageserver
      rumdl
      rust-analyzer
      shfmt
      swi-prolog
      tex-fmt
      texlab
      tinymist
      tombi
      typstyle
      yaml-language-server

      # Python
      ruff
      ty

      # ltex-ls
      # typos-lsp
      # typst-languagetool
    ];
    languages = {
      language-server = {
        harper-ls.config.harper-ls = {
          dialect = "Australian";
        };
        # tinymist.config = {
        #   projectResolution = "lockDatabase";
        #   outputPath = "$root/../target/$dir/$name";
        #   exportPdf = "onType";
        #   rootPath = "/src";
        #   formatterMode = "typstyle";
        # };
      };

      language = [
        {
          name = "nix";
          auto-format = true;
          formatter = {
            command = "nixfmt";
            args = [
              "--strict"
              "-"
            ];
          };
        }
        {
          name = "python";
          file-types = [
            "py"
            "pyi"
            "py3"
            "pyw"
            "ptl"
            "rpy"
            "cpy"
            "ipy"
            "pyt"
            { glob = ".python_history"; }
            { glob = ".pythonstartup"; }
            { glob = ".pythonrc"; }
            { glob = "*SConstruct"; }
            { glob = "*SConscript"; }
            { glob = "*sconstruct"; }
            # Extras
            "sage"
            "spyx"
          ];
          auto-format = true;
        }
        {
          name = "java";
          indent = {
            tab-width = 4;
            unit = "    ";
          };
          auto-format = true;
          formatter = {
            command = "google-java-format";
            args = [
              "--aosp"
              "-"
            ];
          };
        }
        {
          name = "toml";
          auto-format = true;
          formatter = {
            command = "tombi";
            args = [
              "format"
              "--offline"
              "-"
            ];
          };
        }
        {
          name = "markdown";
          auto-format = true;
          formatter = {
            command = "rumdl";
            args = [
              "fmt"
              "--no-cache"
              "--unfixable"
              "MD001,MD014,MD025,MD026,MD040"
              "-"
            ];
          };
        }
        {
          name = "yaml";
          auto-format = true;
          formatter = {
            command = "prettier";
            args = [
              "--parser"
              "yaml"
              "--stdin-filepath"
              "%{buffer_name}"
            ];
          };
        }
        {
          name = "bash";
          auto-format = true;
          formatter = {
            command = "shfmt";
            args = [ "-" ];
          };
        }
        {
          name = "typst";
          auto-format = true;
          formatter.command = "typstyle";
          language-servers = [
            "tinymist"
            "harper-ls"
          ];
        }
        {
          name = "latex";
          auto-format = true;
          formatter = {
            command = "tex-fmt";
            args = [
              "--stdin"
              "--nowrap"
            ];
          };
          language-servers = [
            "texlab"
            "harper-ls"
          ];
        }
      ];
    };
  };
}
