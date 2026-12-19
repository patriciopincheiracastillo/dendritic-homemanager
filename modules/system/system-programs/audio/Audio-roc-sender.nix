{ lib, ... }: {
flake.nixosModules.audio-roc-sender = { config, ... }: {
    options.custom.audio.roc.targetIp = lib.mkOption {
      type = lib.types.str;
      description = "IP fija (LAN o Tailscale) del HTPC receptor ROC.";
    };

    config = {
      services.pipewire.extraConfig.pipewire."20-roc-sink" = {
        "context.modules" = [
          {
            name = "libpipewire-module-roc-sink";
            args = {
              # Reed-Solomon (m=8): menor latencia frente a ldpc; usa "disable" si tu LAN es cableada sin pérdidas
              "fec.code" = "rs8m";
              "remote.ip" = config.custom.audio.roc.targetIp;
              "remote.source.port" = 10001;
              "remote.repair.port" = 10002;
              "remote.control.port" = 10003;
              "sink.name" = "roc-sink-htpc";
              "sink.props" = {
                "node.name" = "roc-sink-htpc";
                "node.description" = "HTPC (ROC)";
              };
              "audio.position" = [ "FL" "FR" ];
              "log.level" = "DEFAULT";
            };
            # Evita que PipeWire falle al arrancar si el módulo no estuviera disponible
            flags = [ "ifexists" "nofail" ];
          }
        ];
      };
    };
  };
}
