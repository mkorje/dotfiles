{
  lib,
  config,
  pkgs,
  ...
}:

let
  inherit (lib)
    mkEnableOption
    mkOption
    mkIf
    types
    optionals
    ;
  cfg = config.nvidia;
in
{
  options.nvidia = {
    enable = mkEnableOption "NVIDIA";
    headless = mkOption {
      type = types.bool;
      default = false;
      example = true;
      description = "Whether the host is headless.";
    };
    cuda = mkEnableOption "CUDA";
  };

  config = mkIf cfg.enable {
    hardware.graphics.enable = true;
    services.xserver.videoDrivers = [ "nvidia" ];
    hardware.nvidia.open = true;
    hardware.nvidia.nvidiaSettings = !cfg.headless;
    hardware.nvidia.powerManagement.enable = !cfg.headless;

    environment.sessionVariables = {
      NVD_BACKEND = "direct";
      LIBVA_DRIVER_NAME = "nvidia";
      __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    };

    allowedUnfreePackages = [ "nvidia-x11" ] ++ optionals (!cfg.headless) [ "nvidia-settings" ];

    nixpkgs.config.cudaSupport = cfg.cuda;
    nix.settings = mkIf cfg.cuda {
      substituters = [
        "https://cache.nixos-cuda.org"
        # "https://cache.flox.dev"
      ];
      trusted-public-keys = [
        "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
        # "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs="
      ];
    };
    services.ollama.package = mkIf cfg.cuda pkgs.ollama-cuda;
  };
}
