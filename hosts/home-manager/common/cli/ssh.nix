{ pkgs, ... }:

let
  gitIdentityFile = "~/.ssh/id_ed25519_sk_rk_git-auth";

in
{
  home.packages = [ (pkgs.callPackage ./pkgs/uni-connect.nix { }) ];

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "github.com" = {
        User = "git";
        IdentityFile = gitIdentityFile;
      };

      "codeberg.org" = {
        User = "git";
        IdentityFile = gitIdentityFile;
      };

      "git.sr.ht" = {
        User = "git";
        IdentityFile = gitIdentityFile;
      };

      "gitlab.com" = {
        User = "git";
        IdentityFile = gitIdentityFile;
      };

      "spartan" = {
        User = "kortgem";
        HostName = "spartan.hpc.unimelb.edu.au";
        ProxyCommand = "uni-connect %h %p";
        ControlPersist = "no";
      };

      "magma" = {
        User = "mkorje";
        HostName = "dirichlet";
        IdentityFile = "~/.ssh/id_ed25519_sk_rk_magma";
      };

      "meness" = {
        User = "admin";
        HostName = "172.16.1.100";
        IdentityFile = "~/.ssh/id_ed25519_sk_rk_nixos";
      };

      "compute-meness" = {
        User = "compute-scheduler";
        HostName = "172.16.1.100";
        IdentityFile = "~/.ssh/id_ed25519_sk_rk_compute";
      };

      "laima" = {
        User = "admin";
        HostName = "5.223.68.149";
        IdentityFile = "~/.ssh/id_ed25519_sk_rk_nixos";
      };

      "*" = {
        AddKeysToAgent = "no";
        Compression = true;
        ControlMaster = "auto";
        ControlPath = "~/.ssh/control-%r@%h:%p";
        ControlPersist = "10m";
        IPQoS = "none";
        IdentitiesOnly = true;
      };
    };
  };
}
