{
  config,
  pkgs,
  lib,
  ...
}:

let
  inherit (lib)
    mapAttrs
    mapAttrs'
    mapAttrsToList
    nameValuePair
    concatMapAttrs
    toUpper
    ;

  cameras = {
    front = {
      ip = "172.19.0.110";
      subSubtype = 2;
    };
    back = {
      ip = "172.19.0.120";
      subSubtype = 2;
    };
    door = {
      ip = "172.19.0.130";
      subSubtype = 1;
    };
    side = {
      ip = "172.19.0.140";
      subSubtype = 1;
    };
  };

  passwordEnv = name: "${toUpper name}_PASSWORD";
  mkRtsp =
    ip: name: subtype:
    "rtsp://stream:\${${passwordEnv name}}@${ip}/cam/realmonitor?channel=1&subtype=${toString subtype}";
in
{
  services.frigate.enable = true;
  services.frigate.package = pkgs.frigate.overrideAttrs (prev: {
    patches = prev.patches ++ [
      (pkgs.replaceVars ./frigate-journald-logs.patch {
        journalctl = lib.getExe' pkgs.systemd "journalctl";
      })
      ./frigate-ollama-image-tokens.patch
    ];
    postPatch = prev.postPatch + ''
      substituteInPlace frigate/const.py \
        --replace-fail '/var/cache/frigate/model_cache' '/var/lib/frigate/model_cache'
    '';
  });
  systemd.services.frigate.serviceConfig.SupplementaryGroups = [ "systemd-journal" ];
  services.frigate.hostname = "frigate.pist.is";
  services.frigate.settings.version = "0.18-0";
  services.frigate.settings.telemetry.version_check = false;

  systemd.services.frigate.environment.LD_LIBRARY_PATH = lib.mkForce (
    lib.makeLibraryPath (
      with pkgs;
      [
        libedgetpu
        addDriverRunpath.driverLink
      ]
    )
  );
  services.frigate.vaapiDriver = "nvidia";
  services.frigate.settings.ffmpeg = {
    hwaccel_args = "preset-nvidia";
    input_args = "preset-rtsp-restream-low-latency";
    output_args.record = "preset-record-generic-audio-copy";
  };

  services.frigate.settings.ui = {
    timezone = "Australia/Melbourne";
    time_format = "12hour";
  };

  services.frigate.settings.detect.enabled = true;
  services.frigate.settings.face_recognition.enabled = true;
  services.frigate.settings.face_recognition.model_size = "large";
  services.frigate.settings.objects.track = [
    "person"
    "car"
  ];
  services.frigate.settings.review.alerts.labels = [ "person" ];
  services.frigate.settings.detectors = {
    coral1 = {
      type = "edgetpu";
      device = "pci:0";
    };
    coral2 = {
      type = "edgetpu";
      device = "pci:1";
    };
  };

  services.frigate.settings.genai.default = {
    provider = "ollama";
    base_url = "http://localhost:11434";
    model = "qwen3-vl:8b";
    roles = [
      "descriptions"
      "chat"
    ];
    provider_options = {
      keep_alive = -1;
      options.num_ctx = 16384;
    };
  };
  services.frigate.settings.review.genai = {
    enabled = true;
    image_source = "recordings";
  };
  services.frigate.settings.objects.genai = {
    enabled = true;
    objects = [ "person" ];
    object_prompts.person = "Examine the person in these images from the {camera} security camera of a house. If they are identified as {sub_label}, refer to them by name. What are they doing and what might their actions suggest about their intent (e.g., delivering something, approaching a door, leaving an area, standing still)? If they are carrying or interacting with a package, include details about its source or destination. Do not describe the surroundings or static details. Keep your response direct and brief, at most a couple of sentences, with no introduction or conclusion.";
  };

  services.ollama = {
    enable = true;
    user = "ollama";
    modelsDir = "/var/lib/ollama-models";
    loadModels = [ "qwen3-vl:8b" ];
    environmentVariables = {
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";
    };
  };

  services.frigate.settings.semantic_search = {
    enabled = true;
    model = "jinav1";
    model_size = "large";
  };

  services.frigate.settings.birdseye.enabled = false;
  services.frigate.settings.audio.enabled = true;
  services.frigate.settings.logger.logs."frigate.data_processing.post.audio_transcription" = "debug";
  services.frigate.settings.audio_transcription = {
    enabled = true;
    device = "GPU";
    model_size = "large";
  };
  services.frigate.settings.snapshots.enabled = true;
  services.frigate.settings.record = {
    enabled = true;
    continuous.days = 0;
    motion.days = 3;
    alerts.retain.days = 10;
    detections.retain.days = 10;
  };

  services.frigate.settings.go2rtc.streams = concatMapAttrs (name: _: {
    ${name} = [ ];
    "${name}_sub" = [ ];
  }) cameras;

  services.frigate.settings.camera_groups = {
    Front = {
      order = 1;
      icon = "LuDoorOpen";
      cameras = [
        "front"
        "door"
      ];
    };
    Back = {
      order = 2;
      icon = "LuFlower2";
      cameras = "back";
    };
    Side = {
      order = 3;
      icon = "LuTrash2";
      cameras = "side";
    };
  };

  services.frigate.settings.cameras = mapAttrs (name: cam: {
    webui_url = "http://${cam.ip}";
    ffmpeg.inputs = [
      {
        path = "rtsp://127.0.0.1:8554/${name}";
        roles = [ "record" ];
      }
      {
        path = "rtsp://127.0.0.1:8554/${name}_sub";
        roles = [
          "audio"
          "detect"
        ];
      }
    ];
  }) cameras;

  services.go2rtc.enable = true;
  services.go2rtc.settings.api.listen = "127.0.0.1:1984";
  services.go2rtc.settings.streams = concatMapAttrs (name: cam: {
    ${name} = mkRtsp cam.ip name 0;
    "${name}_sub" = mkRtsp cam.ip name cam.subSubtype;
  }) cameras;
  systemd.services.go2rtc.serviceConfig.LoadCredential = mapAttrsToList (
    name: _: "${passwordEnv name}:${config.sops.secrets."frigate/cameras/${name}/password".path}"
  ) cameras;
  sops.secrets = mapAttrs' (
    name: _: nameValuePair "frigate/cameras/${name}/password" { owner = "frigate"; }
  ) cameras;

  services.nginx.virtualHosts."${config.services.frigate.hostname}" = {
    default = true;
    forceSSL = true;
    enableACME = true;
    acmeRoot = null;
    kTLS = true;
  };

  environment.persistence."/persist".directories = [
    {
      directory = config.services.ollama.modelsDir;
      inherit (config.services.ollama) user group;
      mode = "0750";
    }
  ];

  networking.firewall.allowedTCPPorts = [
    80
    443
  ];
}
