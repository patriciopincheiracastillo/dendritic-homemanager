{...}: {
flake.nixosModules.audio-hdmi-avr = { ... }: {
    services.pipewire.wireplumber.extraConfig."20-hdmi-avr" = {
      "monitor.alsa.rules" = [
        {
          matches = [
            # Comodín inicial; cuando conectes el HTPC al Marantz, afina este filtro
            # con el `node.name` exacto de tu salida HDMI (vía `pw-dump | grep node.name`).
            { "node.name" = "~alsa_output.*"; }
          ];
          actions = {
            update-props = {
              # Desactiva la suspensión automática del nodo (por defecto 5 s) para evitar
              # silencios o chasquidos cuando el receptor AV vuelve de reposo.
              "session.suspend-timeout-seconds" = 0;

              # Formatos IEC958 de ejemplo de la documentación de WirePlumber 0.5.19.
              # Nota: `pipewire-props(7)` documenta `TRUEHD` y `DTSHD` en mayúsculas;
              # verifica con `pw-cli` o `pavucontrol-qt` qué valores reconoce tu nodo.
              "iec958.codecs" = [ "PCM" "DTS" "AC3" "EAC3" "TrueHD" "DTS-HD" ];
            };
          };
        }
      ];
    };

    # Respaldo opcional a nivel de kernel si notas silencios/chasquidos al empezar
    # un audio aun con suspend-timeout-seconds = 0 (confirma antes con `lspci -k`
    # que tu salida de audio HDMI usa el módulo `snd_hda_intel`):
    # boot.extraModprobeConfig = ''
    #   options snd_hda_intel power_save=0 power_save_controller=N
    # '';
  };
}
