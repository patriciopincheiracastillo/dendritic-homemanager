{ lib, ... }: {
  # Mueve `services.lact.enable = true;` aquí desde `graphics-amd.nix` para reutilizarlo
  # en AMD (junto a hardware.amdgpu.overdrive.enable), NVIDIA e Intel Arc.
  flake.nixosModules.power-gpu-lact = { ... }: {
    services.lact = {
      enable = lib.mkDefault true;

      # Declarativo: sustituye `/etc/lact/config.yaml` cuando ya tengas tus valores estables.
      # Mientras calibras, deja `settings` comentado; luego traslada los valores reales aquí
      # (ID de GPU exacto, power_cap, performance_level / power_mizer_mode, curvas, etc.).
      # settings = {
      #   daemon = {
      #     log_level = "info";
      #     admin_group = "wheel";
      #   };
      #   gpus = {
      #     "<ID_DE_TU_GPU>" = {
      #       power_cap = 250.0;
      #     };
      #   };
      # };
    };
  };
}
