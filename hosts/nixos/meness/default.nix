{
  imports = [
    ./hardware.nix
    ./frigate.nix
    ./compute.nix
    ../common
    ../common/compute.nix
    ../common/secureboot.nix
    ../common/acme.nix
    ../common/server
  ];

  nvidia = {
    enable = true;
    headless = true;
    cuda = true;
  };

  systemd.network.networks."10-wan" = {
    matchConfig.Type = "ether";
    linkConfig.RequiredForOnline = "routable";
    address = [
      "172.16.1.100/16"
    ];
    gateway = [
      "172.16.0.1"
    ];
  };

  system.stateVersion = "25.05";
}
