{lib, ...}: {
flake.nixosModules.graphics-amd = { ... }: {
    hardware.amdgpu = {
      # OpenCL vía runtime ROCm (no obligatorio para escritorio o gaming)
      opencl.enable = lib.mkDefault false;

      # Descomenta ambos solo si quieres ajuste de frecuencias/voltaje/ventiladores con LACT:
       overdrive.enable = lib.mkDefault true;

      # `initrd.enable` solo adelanta la carga de `amdgpu` en el arranque (Plymouth/early KMS);
      # no mejora la resolución ni la frecuencia de la sesión gráfica.
      initrd.enable = lib.mkDefault false;
    };
  };
}
