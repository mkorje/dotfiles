{
  services.openssh = {
    enable = true;
    settings.PermitRootLogin = "no";
    settings.PasswordAuthentication = false;
    settings.AllowUsers = [ "admin" ];
    settings.KbdInteractiveAuthentication = false;
    settings.LogLevel = "VERBOSE";
    hostKeys = [
      {
        path = "/persist/ssh/keys/ssh_host_mldsa44_ed25519_key";
        type = "mldsa44-ed25519";
      }
    ];
  };
}
