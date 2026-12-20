{ lib, ... }: {
  # 1. Base común: Mesa, OpenGL, Vulkan y VA-API
  flake.nixosModules.graphics = { ... }: {
    hardware.graphics = {
      enable = lib.mkDefault true;
      # Librerías de 32 bits necesarias para gaming (Steam/Wine/Jovian).
      # En el NAS pon `hardware.graphics.enable32Bit = false;`
      enable32Bit = lib.mkDefault true;
    };
  };
}
