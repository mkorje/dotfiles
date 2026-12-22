{ pkgs, ... }:

{
  imports = [
    ./default/btrfs.nix
    ./default/impermanence.nix
    ./default/nix.nix
    ./default/nixpkgs-issue-55674.nix
    ./default/sops.nix
  ];

  services.userborn = {
    enable = true;
    passwordFilesLocation = "/var/lib/nixos";
  };
  users.mutableUsers = false;
  users.users."root".hashedPassword = "!";

  boot.loader.grub.enable = false;

  system.etc.overlay.enable = true;

  documentation.man.cache.enable = false;

  environment.defaultPackages = [ ];
  environment.systemPackages = [
    pkgs.git
    pkgs.cifs-utils
    pkgs.killall
    pkgs.rsync
    pkgs.tmux
    pkgs.smartmontools
  ];

  services.timesyncd.enable = true;
  networking.timeServers = [
    "0.pool.ntp.org"
    "1.pool.ntp.org"
    "2.pool.ntp.org"
    "3.pool.ntp.org"
  ];

  i18n.defaultLocale = "en_AU.UTF-8";
  time.timeZone = "Australia/Melbourne";

  networking.nftables.enable = true;
  networking.firewall.pingLimit = "2/second";

  systemd.network.enable = true;
  networking.useDHCP = false;

  services.resolved.enable = true;
  networking.nameservers = [
    "9.9.9.9"
    "149.112.112.112"
    "2620:fe::fe"
    "2620:fe::9"
  ];

  security.sudo.enable = false;
  security.doas = {
    enable = true;
    extraRules = [
      {
        groups = [ "wheel" ];
        keepEnv = true;
        persist = true;
      }
    ];
  };

  services.openssh = {
    settings.PermitRootLogin = "no";
    settings.PasswordAuthentication = false;
    settings.KbdInteractiveAuthentication = false;
    settings.LogLevel = "VERBOSE";
    hostKeys = [
      {
        path = "/persist/ssh/keys/ssh_host_mldsa44_ed25519_key";
        type = "mldsa44-ed25519";
      }
    ];
  };

  # services.clamav
}
