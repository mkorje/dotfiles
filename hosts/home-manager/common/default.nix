{
  inputs,
  pkgs,
  ...
}:

{
  imports = [
    # sops-nix.homeManagerModules.sops
    inputs.catppuccin.homeModules.catppuccin
    inputs.self.homeModules.protonmail-bridge
    inputs.self.homeModules.unimelb
    inputs.compute.homeModules.default

    ./cli
    ./code
    ./editor
    ./shell
    ./tty

    ./wayland

    ./email.nix
    ./browsers.nix
    ./printing.nix

    ./science.nix
  ];

  home = {
    username = "mkorje";
    homeDirectory = "/home/mkorje";
    stateVersion = "26.05";
  };

  programs.home-manager.enable = true;

  catppuccin = {
    autoEnable = true;
    enable = true;
    accent = "mauve";
    flavor = "mocha";
  };

  services.udiskie = {
    enable = true;
    settings = {
      device_config = [
        {
          id_label = "ssd";
          options = [
            "noatime"
            "compress-force=zstd:1"
          ];
        }
      ];
    };
  };

  programs.compute = {
    enable = true;
    scheduler = "compute-meness";
  };

  # very nice music player
  services.amberol.enable = true;

  home.packages = with pkgs; [
    # fonts
    nerd-fonts.blex-mono
    arkpandora_ttf
    liberation_ttf

    keepassxc
    gopass
    pcmanfm
    #electrum-ltc
    qbittorrent
    signal-desktop

    # proton-pass
    proton-pass-cli
    proton-drive-cli

    rclone
    glow # markdown viewer
    pandoc

    ente-auth
    ente-cli
    ente-desktop

    # anki

    filen-cli
    filen-desktop

    simplex-chat-desktop

    gramps

    # insecure
    # cinny-desktop
  ];
}
