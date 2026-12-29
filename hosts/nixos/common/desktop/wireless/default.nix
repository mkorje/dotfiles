{ config, lib, ... }:

{
  networking.wireless = {
    enable = true;
    userControlled = true;
    secretsFile = config.sops.templates."wireless-secrets".path;
    extraConfigFiles = [ config.sops.templates."wireless.conf".path ];
    extraConfig = ''
      mac_addr=1
      preassoc_mac_addr=1
      rand_addr_lifetime=86400
    '';
  };
  systemd.services.wpa_supplicant.serviceConfig.BindReadOnlyPaths = [
    "${config.services.userborn.passwordFilesLocation}/group"
  ];
  users.users."mkorje".extraGroups = [ "wpa_supplicant" ];

  services.mullvad-vpn.enable = lib.mkForce false;
  services.tailscale.enable = lib.mkForce true;
  networking.nameservers = lib.mkForce [
    "100.100.100.100"
    "194.242.2.2"
    "2a07:e340::2"
  ];
  networking.search = lib.mkForce [ "zebroid-wyvern.ts.net" ];

  sops.secrets = {
    # $ printf %s 'passphrase' | basenc --base16 -w0
    "networking/wireless/Aether/passphrase".sopsFile = ./secrets.yaml;
    "networking/wireless/TeamSAM/passphrase".sopsFile = ./secrets.yaml;
    "networking/wireless/eduroam/identity".sopsFile = ./secrets.yaml;
    "networking/wireless/eduroam/password".sopsFile = ./secrets.yaml;
  };

  sops.templates = {
    "wireless-secrets" = {
      owner = "wpa_supplicant";
      restartUnits = [ "wpa_supplicant.service" ];
      content = ''
        TeamSAM=${config.sops.placeholder."networking/wireless/TeamSAM/passphrase"}
        eduroam=${config.sops.placeholder."networking/wireless/eduroam/password"}
      '';
    };

    "wireless.conf" = {
      owner = "wpa_supplicant";
      restartUnits = [ "wpa_supplicant.service" ];
      content = ''
        network={
          ssid="Aether"
          key_mgmt=SAE FT-SAE
          sae_password=${config.sops.placeholder."networking/wireless/Aether/passphrase"}
          priority=1
        }
        network={
          ssid="TeamSAM"
          key_mgmt=SAE FT-SAE WPA-PSK FT-PSK
          psk=ext:TeamSAM
          sae_password="${config.sops.placeholder."networking/wireless/TeamSAM/passphrase"}"
          priority=1
        }
        network={
          ssid="TeamSAM"
          key_mgmt=WPA-PSK FT-PSK
          psk=ext:TeamSAM
        }
        network={
          ssid="eduroam"
          key_mgmt=WPA-EAP WPA-EAP-SHA256
          eap=PEAP
          anonymous_identity="anonymous@student.unimelb.edu.au"
          identity="${config.sops.placeholder."networking/wireless/eduroam/identity"}"
          password=ext:eduroam
          phase2="auth=MSCHAPV2"
        }
      '';
    };
  };
}
