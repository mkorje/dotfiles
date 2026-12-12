{
  pkgs,
  lib,
  inputs,
  ...
}:

{
  imports = [
    ./documents.nix
    inputs.direnv-instant.homeModules.direnv-instant
  ];

  allowedUnfreePackages = [
    "claude-code"
    "antigravity-cli"
  ];

  home.packages = with pkgs; [
    (pkgs.writeShellScriptBin "qemu-system-x86_64-uefi" ''
      qemu-system-x86_64 \
        -bios ${pkgs.OVMF.fd}/FV/OVMF.fd \
        "$@"
    '')
    qemu
    nasm

    (pkgs.llm-agents.claude-code.override { disableTelemetry = true; })
    # TODO: drop once llm-agents catches up
    (pkgs.llm-agents.codex.override {
      versionData = lib.importJSON "${inputs.llm-agents}/packages/codex/hashes.json" // {
        version = "0.177.3";
        hash = "sha256-+F6+o65JDjYEDPFZ0GNbDdnQuarpK1mVULhpjVS+3P0=";
        cargoHash = "sha256-4XOkig02TrRv/AKcyG9YHr28cKuBEi1SM35sNDNWlzA=";
      };
    })
    pkgs.llm-agents.antigravity-cli

    watchexec

    clippy
    rustc
    cargo
    rustfmt
  ];

  programs.direnv-instant.enable = true;
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    silent = true;
  };
}
