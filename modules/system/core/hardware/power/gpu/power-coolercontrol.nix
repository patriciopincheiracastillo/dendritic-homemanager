{ ... }: {
  # Curvas de ventiladores para CPU/caja/GPU (funciona en AMD, Intel y NVIDIA;
  # ya NO uses `programs.coolercontrol.nvidiaSupport`, fue eliminada en nixpkgs).
  flake.nixosModules.power-coolercontrol = { ... }: {
    programs.coolercontrol.enable = true;
  };
}
