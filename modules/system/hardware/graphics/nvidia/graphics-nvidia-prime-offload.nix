{lib, ...}: {
# 2D. Laptops híbridas (iGPU + NVIDIA dGPU): modo PRIME Offload (compatible con Wayland)
  #     Nota: `prime.sync` y `prime.reverseSync` solo funcionan en X11, no en Wayland.
  flake.nixosModules.graphics-nvidia-prime-offload = { ... }: {
    # Añade "modesetting" (si tu iGPU es Intel) o "amdgpu" (si tu iGPU es AMD):
    # services.xserver.videoDrivers = [ "modesetting" ];

    hardware.nvidia.prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true; # Provee el comando `nvidia-offload`
      };

      # Sustituye con los Bus ID reales en decimal (formato wiki oficial, p. ej. `PCI:0@0:2:0` y `PCI:1@0:0:0`).
      # Puedes obtenerlos con `lshw -c display` o `lspci`.
      intelBusId = "PCI:0@0:2:0";
      # amdgpuBusId = "PCI:5@0:0:0"; # Usa este en lugar de intelBusId si la iGPU es AMD
      nvidiaBusId = "PCI:1@0:0:0";
    };
  };
}
