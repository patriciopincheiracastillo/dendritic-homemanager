{lib, ...}: {
#     Si tienes iGPU Intel o AMD, NO actives este módulo: usa la aceleración de la iGPU.
  #     Limitación: NO funciona en Chrome; está orientado principalmente a Firefox.
  flake.nixosModules.graphics-nvidia-vaapi = { config, ... }: {
    # `hardware.nvidia.videoAcceleration` ya viene en `true` por defecto en NixOS,
    # incluyendo `nvidia-vaapi-driver` en `hardware.graphics.extraPackages`.
    environment.variables = {
      LIBVA_DRIVER_NAME = "nvidia";
      # En drivers 525+, el backend EGL presenta una regresión; se recomienda `direct`
      NVD_BACKEND = "direct";
      MOZ_DISABLE_RDD_SANDBOX = "1";
    };

    # Si gestionas Firefox con Home Manager en lugar de NixOS, mueve estas preferencias allá.
    programs.firefox.preferences = lib.mkIf config.programs.firefox.enable (
      let
        ffVersion = config.programs.firefox.package.version;
      in
      {
        "media.ffmpeg.vaapi.enabled" = lib.versionOlder ffVersion "137.0.0";
        "media.hardware-video-decoding.force-enabled" = lib.versionAtLeast ffVersion "137.0.0";
        "media.rdd-ffmpeg.enabled" = lib.versionOlder ffVersion "97.0.0";
        "gfx.x11-egl.force-enabled" = true;
        "widget.dmabuf.force-enabled" = true;
        # Pon `true` solo si `vainfo` confirma soporte AV1 en tu GPU
        "media.av1.enabled" = false;
      }
    );
  };
}
