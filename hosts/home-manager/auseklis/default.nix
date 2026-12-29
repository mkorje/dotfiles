{
  config,
  inputs,
  lib,
  osConfig,
  pkgs,
  ...
}:

let
  inherit (lib.generators) mkLuaInline;
  hyprctl = lib.getExe' osConfig.programs.hyprland.package "hyprctl";
  pidof = lib.getExe' pkgs.procps "pidof";
  setHint =
    name: value:
    lib.concatStringsSep " " [
      (lib.getExe' osConfig.systemd.package "busctl")
      "call org.freedesktop.login1 /org/freedesktop/login1/session/auto"
      "org.freedesktop.login1.Session Set${name}Hint b ${lib.boolToString value}"
    ];
  away = pkgs.writeShellApplication {
    name = "away";
    runtimeInputs = [
      pkgs.coreutils
      osConfig.systemd.package
    ];
    text = ''
      marker="$XDG_RUNTIME_DIR/away"
      razer() {
        local devices=()
        read -ra devices < <(
          busctl --user call org.razer /org/razer razer.devices getDevices 2>/dev/null |
            tr -d '"' | cut -d' ' -f3-
        ) || true
        for device in "''${devices[@]}"; do
          busctl --user call org.razer "/org/razer/device/$device" razer.device.misc "$1" || true
        done
      }
      case "''${1-}" in
        off)
          if [ -e "$marker" ]; then
            exit 0
          fi
          touch "$marker"
          ${hyprctl} dispatch 'hl.dsp.dpms({action = "off"})'
          razer suspendDevice
          ;;
        on)
          if [ ! -e "$marker" ]; then
            exit 0
          fi
          rm -f "$marker"
          ${hyprctl} dispatch 'hl.dsp.dpms({action = "on"})'
          razer resumeDevice
          ;;
        *)
          echo "usage: away off|on" >&2
          exit 2
          ;;
      esac
    '';
  };
in
{
  imports = [
    ../common
    inputs.self.homeModules.monitors
  ];

  desktop.monitors = [
    {
      name = "DP-3";
      primary = true;
      width = 2560;
      height = 1440;
      refreshRate = 144;
      wallpaper = ./wallhaven-3lrmm9_2560x1440.png;
    }
    {
      name = "DP-2";
      width = 1920;
      height = 1080;
      refreshRate = 144;
      x = -1920;
      wallpaper = ./wallhaven-3lrmm9_1920x1080.png;
    }
  ];

  services.ssh-tpm-agent.enable = true;

  programs.ssh.settings."compute-meness" = {
    IdentityAgent = "\${XDG_RUNTIME_DIR}/ssh-tpm-agent.sock";
    IdentityFile = lib.mkForce [
      "~/.ssh/id_ecdsa_tpm_compute.pub"
      "~/.ssh/id_ed25519_sk_rk_compute"
    ];
  };

  programs.compute.notifications.enable = true;

  programs.hyprlock.enable = true;

  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "${pidof} hyprlock || ${lib.getExe config.programs.hyprlock.package}";
        on_lock_cmd = setHint "Locked" true;
        on_unlock_cmd = setHint "Locked" false;
        inhibit_sleep = 0;
      };
      listener = [
        {
          timeout = 30;
          condition_cmd = "${pidof} hyprlock";
          condition_retry = 5;
          on-timeout = "${lib.getExe away} off";
          on-resume = "${lib.getExe away} on";
        }
        {
          timeout = 60;
          on-timeout = setHint "Idle" true;
          on-resume = setHint "Idle" false;
        }
        {
          timeout = 600;
          on-timeout = "${lib.getExe' osConfig.systemd.package "loginctl"} lock-session";
        }
        {
          timeout = 630;
          on-timeout = "${lib.getExe away} off";
          on-resume = "${lib.getExe away} on";
        }
      ];
    };
  };

  wayland.windowManager.hyprland.settings.bind = [
    {
      _args = [
        (mkLuaInline ''mod .. " + Escape"'')
        (mkLuaInline ''hl.dsp.exec_cmd("loginctl lock-session")'')
      ];
    }
  ];

  wayland.windowManager.hyprland.settings.on = {
    _args = [
      "hyprland.start"
      (mkLuaInline ''
        function()
          hl.exec_cmd("uwsm-app -- mullvad-vpn", { workspace = "9 silent" })
          hl.dispatch(hl.dsp.focus({ workspace = 1 }))
        end
      '')
    ];
  };
}
