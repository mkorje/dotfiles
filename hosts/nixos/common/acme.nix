{ config, ... }:

{
  sops.secrets."acme/hetzner/apiKey" = { };

  security.acme = {
    acceptTerms = true;
    defaults = {
      email = "acme@mkor.je";
      keyType = "ec384";
      dnsProvider = "hetzner";
      credentialFiles."HETZNER_API_TOKEN_FILE" = config.sops.secrets."acme/hetzner/apiKey".path;
      inherit (config.services.nginx) group;
    };
  };

  environment.persistence."/persist".directories = [
    "/var/lib/acme"
  ];
}
