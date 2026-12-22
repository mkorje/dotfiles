{ inputs, ... }:

{
  imports = [ inputs.compute.nixosModules.default ];

  services.openssh.settings.AllowUsers = [ "compute-worker" ];

  nix.settings.trusted-public-keys = [
    "auseklis-compute-1:IH6gNDZJWHldsK3xkJALAFRJYA0zpHfHt3cvDnLDN/k="
  ];

  services.compute = {
    worker = {
      enable = true;
      authorizedKeys = [
        "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAxx9AQFq1Tp5gh08BcXMn+BZVbR00VC9SNr/I0ywPF7kojQCCgMgy+kOO371y387NRpXVSnVdOsqDxWoute5VUBM8wnbwIjJfsVi+seIzO8S6Usj+Zzw+8gV0yPAiQ17y+9HUXyZ4A7fvgsyco3L8TdBMJqUzNT6n4Wx8HRfe7V2aKMevCnvdyi8ONSQ5SxRFmj0p1JINmZBM8VRRy+KtxXAy42/x+S+Wa7ELw9pGq+8KL0OoKr56POnTGsu7K096nydJB+YeyInOqr6HNF3MEaQsVfFbaNn085aKBBovdeKx954bDCNC3pOHt5+xh5FHQuYNC5Wh26Y9xPRJ8H6ZuC44dWdgbZ80WQbtXLnwmpjSpaGI1UoM1NvHWLZ+ZdvdZLBYb+18HMMtDCx1756QIeho2nJKNkedmhmsLVNsFb+84L1gSwTGySYAlfx79bsmvS5aKBWqj3hrI4bINYCW5D6Zh7TA6+I1+93ZuZtu/sbicFUbu5FwAtrRAJ6I5oE1UdSaVrlLawWvP1YMXvUmiCeVSYMJ7UWWaUq/5xQH/l2xtBKK6KTq07cr5nGQEmpKTlm6rn4ZujZUSeCPco6h3cFmSxCEMKNqbh3los1ZNo/JTqaScvIeA/5TATdJTxbt01F6+WsIeAI1LcPD0ybNPaVfj6AowF7uaEmr2Y/Y6WSgjpXHLLdFfJULlcnkjMMBhL8K7N6ZTd5LraFdzYMIt11AwLt8V7D8tiT06hh4kGowb1I2ZZFLTiia/5p8iPH3mJ6gOJusr4lbcWqAKv/UJ086yNsY2an8YSawLcHFacBTO7OLMnf+Gx0efYGRWlaPocZIsbIDqtJBHlZYT8jnb+z1QSXNQw2aHl0H7e3DVW+CnCpmMCoWzhCYMTv7hqMenvaWXfqrWyXaoPDpl02Whbws/BoHFU3Rr8I8JUmB6rH4RwrVlSywA7pSC3ssUnhD6i1vQ2lfHljBGfl7eH4eKml0FFF9NZo53y0i1xAFeZ4zX9j8E0BsEfoXQ0h6MfydDWPxqE65lmkpRmuiS5/AbAi905P6tazyi5hJlnM1GOOEmuDdvifPTUUAg5J7ZdEKPkERMNJ0mlVwFCrVtqW/FCSdXZ2oChY9IvLx6zh698UQG09AfqSymRciE3QsaCo+zSdhPsJwmyOS3+4ZFP0uEsioqobQmqI/PvIZ3k9CcJY9LDzFPi4ZzzrJ+SjCqO0IFRuGKm2353izXeQD46eSoGckoKZLCIsaZnuTg8jr+TF+xsqHGO/XEX1XN4jq5hCXftXWiHAXKEWfa77+SocVa/a8e8xbeZRXroEUfr2n/5FKCYsH6E/KUqUDVieqIPMRrwC3S5XI47VzY675HangvQA7SQaJ0KBZpeIxycv79GFbqRw6YJJ62KLkTBNQlUQSLl+tiq0S3Gv5vqU95P15vDtAxKC1qfWod98KpO6VYos4to7WiTrQTNUdXLsml8ZCoatb6j27Dx2ndOQSEiFZJuirgiwhEGH9pk4nXY7xcXGYD3Z7j1iwebTXQunVAgfR7RCiPCFwF8mXvB588jBYnUyNdDd+m9eSiguLI2S2JAuW0XddlUMgeslIxnF72UnbZ1t+VteLh80liHQo/cEJdSuUyHBVAxds/hssi7+7u6W15lOPP+GFGr9pNQiZdfs02hBheZPJbmU2h8ae6VEe2ALlbrEFF/8/9WHKAECC+4SDOWZP8xSJLf4IML8WYsD7/BbzCiB2aNgA7CwFU4Ddjt6A2oNYWu9mGh8LL/VOKOhsBbB/eEAOzwZcaMisNmae compute-scheduler@meness"
      ];
      retention = "7d";
      automatic.enable = true;
    };
  };

  environment.persistence."/persist".directories = [
    {
      directory = "/var/lib/compute-queue";
      user = "compute-worker";
      group = "compute-worker";
      mode = "0700";
    }
  ];
}
