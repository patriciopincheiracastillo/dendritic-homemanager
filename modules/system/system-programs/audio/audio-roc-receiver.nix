{ lib, ... }: {
flake.nixosModules.audio-roc-receiver = { ... }: {
    services.pipewire.extraConfig.pipewire."20-roc-source" = {
      "context.modules" = [
        {
          name = "libpipewire-module-roc-source";
          args = {
            "local.ip" = "0.0.0.0";
            "local.source.port" = 10001;
            "local.repair.port" = 10002;
            "local.control.port" = 10003;
            # Valor inicial ilustrativo (la doc oficial ejemplifica 5000 ms, excesivo para uso interactivo).
            # Súbelo si notas cortes por Wi-Fi o bájalo si usas cable.
            "sess.latency.msec" = 100;
            "roc.resampler.profile" = "high";
            "fec.code" = "rs8m";
            "source.name" = "roc-source-pc";
            "source.props" = {
              "node.name" = "roc-source-pc";
              "node.description" = "PC Stream (ROC)";
            };
            "audio.position" = [ "FL" "FR" ];
            "log.level" = "DEFAULT";
          };
          flags = [ "ifexists" "nofail" ];
        }
      ];
    };
    # Puertos estándar de fuente (rtp+rs8m), reparación (rs8m) y control (rtcp)
    networking.firewall.allowedUDPPorts = [ 10001 10002 10003 ];
  };
}
