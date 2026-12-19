{ lib, ... }: {
  flake.nixosModules.audio = { ... }: {
    security.rtkit.enable = lib.mkDefault true;

    services.pipewire = {
      enable = lib.mkDefault true;
      alsa.enable = lib.mkDefault true;
      alsa.support32Bit = lib.mkDefault true;
      pulse.enable = lib.mkDefault true;
      jack.enable = lib.mkDefault true;
      wireplumber.enable = lib.mkDefault true;

      # Permite cambiar la frecuencia al valor nativo del contenido (CD, video, Hi-Res)
      # y así evitar remuestreo innecesario
      extraConfig.pipewire."10-clock-rates" = {
        "context.properties" = {
          "default.clock.rate" = 48000;
          "default.clock.allowed-rates" = [ 44100 48000 88200 96000 192000 ];
        };
      };

      # Calidad del remuestreador cuando sí ocurre conversión (rango 0–14; por defecto 4).
      # 10 mejora el filtrado sin disparar tanto el uso de CPU como 14.
      extraConfig.client."10-resample-quality" = {
        "stream.properties" = {
          "resample.quality" = 10;
        };
      };

      extraConfig.pipewire-pulse."10-resample-quality" = {
        "stream.properties" = {
          "resample.quality" = 10;
        };
      };

      # Códecs Bluetooth de alta calidad (WirePlumber 0.5+ SPA-JSON).
      # No sobrescribimos bluez5.roles para evitar romper los perfiles A2DP (advertencia de la Wiki de NixOS).
      wireplumber.extraConfig."10-bluez-hq" = {
        "monitor.bluez.properties" = {
          "bluez5.enable-sbc-xq" = true;
          "bluez5.enable-msbc" = true;
          "bluez5.enable-hw-volume" = true;
          # Otros soportados si los necesitas: aptx_ll, opus_05, opus_05_51, opus_05_71, faststream
          "bluez5.codecs" = [ "ldac" "aptx_hd" "aptx" "aac" "sbc_xq" "sbc" "lc3" ];
          # hq = 990/909 kbps (también: auto [por defecto], sq = 660/606, mq = 330/303)
          "bluez5.a2dp.ldac.quality" = "hq";
        };
      };
    };
  };
}
