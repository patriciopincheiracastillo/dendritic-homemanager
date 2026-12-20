{lib, ...}: {
# 1A. Intel moderna: Broadwell (2014) en adelante (incluye iGPU modernas y Arc)
  flake.nixosModules.graphics-intel = { config, pkgs, ... }: {
    hardware.graphics = {
      enable = lib.mkDefault true;

      extraPackages = with pkgs; [
        intel-media-driver # VA-API moderno (LIBVA_DRIVER_NAME = "iHD")
        vpl-gpu-rt         # Quick Sync / oneVPL desde Tiger Lake (2020)+ (antes onevpl-intel-gpu)
        # intel-media-sdk        # Solo si tu GPU es anterior a Tiger Lake y usas QSV legado (deprecado)
        # intel-compute-runtime  # Opcional: OpenCL/cómputo en GPUs Intel modernas (p. ej. Arc)
      ];

      # Soporte VA-API de 32 bits (Steam/Wine). Se omite solo si enable32Bit = false (p. ej. NAS)
      extraPackages32 = lib.optionals config.hardware.graphics.enable32Bit [
        pkgs.pkgsi686Linux.intel-vaapi-driver
      ];
    };

    # Opcional: fuerza iHD. Nota de la wiki oficial: en Skylake (2015),
    # intel-vaapi-driver todavía suele rendir mejor en navegadores (Gecko/Chromium).
    environment.sessionVariables = {
      LIBVA_DRIVER_NAME = "iHD";
    };
  };
}
