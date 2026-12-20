{lib, ...}: {
# 2E. Herramientas de monitoreo para NVIDIA (`nvidia-smi` ya viene incluido con el driver)
  flake.nixosModules.graphics-nvidia-tools = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      nvtopPackages.nvidia
    ];
  };
}
