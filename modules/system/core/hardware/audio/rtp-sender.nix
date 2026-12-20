{...}: {
flake.nixosModules.audio-rtp-sender = { config, lib, ... }: {
    options.custom.audio.rtp = {
      targetIp = lib.mkOption {
        type = lib.types.str;
        description = "IP fija LAN o Tailscale del HTPC receptor RTP.";
      };
      port = lib.mkOption {
        type = lib.types.port;
        default = 46000;
        description = "Puerto UDP destino del flujo RTP.";
      };
    };

    config = {
      services.pipewire.extraConfig.pipewire."20-rtp-sink" = {
        "context.modules" = [
          {
            name = "libpipewire-module-rtp-sink";
            args = {
              "destination.ip" = config.custom.audio.rtp.targetIp;
              "destination.port" = config.custom.audio.rtp.port;
              "sess.name" = "PC -> HTPC RTP";
              # "audio" (PCM sin compresión) o "opus"
              "sess.media" = "audio";
              "audio.format" = "S16BE";
              "audio.rate" = 48000;
              # Ejemplo 5.1 (cambia a 2 y [ "FL" "FR" ] si prefieres estéreo)
              "audio.channels" = 6;
              "audio.position" = [ "FL" "FR" "FC" "LFE" "SL" "SR" ];
              "stream.props" = {
                "node.name" = "rtp-sink-htpc";
                "node.description" = "HTPC (RTP 5.1)";
              };
            };
            flags = [ "ifexists" "nofail" ];
          }
        ];
      };
    };
  };
}
