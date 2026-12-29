{
  imports = [
    ./hardware.nix

    ../common

    ../common/compute.nix

    ../common/secureboot.nix

    ../common/desktop

    ../../home-manager
  ];

  services.compute.worker = {
    gpu.enable = true;
    criu.enable = true;
    returnToSleep.enable = true;
  };

  environment.persistence."/persist".directories = [ "/var/lib/compute-power" ];

  nix.settings.secret-key-files = [ "/persist/compute/keys/signing" ];

  security.tpm2.enable = true;
  users.users.mkorje.extraGroups = [ "tss" ];

  security.pam.services.hyprlock = { };
  hardware.openrazer.devicesOffOnScreensaver = false;

  nvidia.enable = true;
  nvidia.cuda = true;

  systemd.network.links."10-wan" = {
    matchConfig.PermanentMACAddress = "04:42:1a:e9:7c:58";
    linkConfig = {
      Name = "lan0";
      WakeOnLan = "magic";
    };
  };

  systemd.network.networks."10-wan" = {
    matchConfig.PermanentMACAddress = "04:42:1a:e9:7c:58";
    linkConfig.RequiredForOnline = "routable";
    address = [ "172.16.2.100/16" ];
    gateway = [ "172.16.0.1" ];
    dns = [ "172.16.0.1" ];
  };

  services.openssh = {
    enable = true;
    openFirewall = false;
  };

  networking.firewall.extraInputRules = ''
    iifname "lan0" ip saddr 172.16.1.100 tcp dport 22 accept
  '';

  networking.nftables.ruleset = ''
    table inet excludeTraffic {
      chain excludeOutgoing {
        type route hook output priority 0; policy accept;
        ip daddr 172.16.0.0/12 ct mark set 0x00000f41 meta mark set 0x6d6f6c65;
      }
    }
  '';
}
