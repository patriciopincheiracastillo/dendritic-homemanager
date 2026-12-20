{...}: {
# Receptor RTP opcional (HTPC)
  flake.nixosModules.audio-rtp-receiver = { config, lib, ... }: {
    options.custom.audio.rtp.port = lib.mkOption {
      type = lib.types.port;
      default = 46000;
      description = "Puerto UDP local para recibir el flujo RTP.";
    };

    config = {
      services.pipewire.extraConfig.pipewire."20-rtp-source" = {
        "context.modules" = [
          {
            name = "libpipewire-module-rtp-source";
            args = {
              # "0.0.0.0" acepta paquetes desde cualquier IP origen
              "source.ip" = "0.0.0.0";
              "source.port" = config.custom.audio.rtp.port;
              "sess.latency.msec" = 100;
              "sess.media" = "audio";
              "audio.format" = "S16BE";
              "audio.rate" = 48000;
              "audio.channels" = 6;
              "audio.position" = [ "FL" "FR" "FC" "LFE" "SL" "SR" ];
              "stream.props" = {
                "node.name" = "rtp-source-pc";
                "node.description" = "PC Stream (RTP 5.1)";
              };
            };
            flags = [ "ifexists" "nofail" ];
          }
        ];
      };

      networking.firewall.allowedUDPPorts = [ config.custom.audio.rtp.port ];
    };
  };
}
