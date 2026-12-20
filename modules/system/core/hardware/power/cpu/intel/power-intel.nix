{ lib, ... }: {
  # SOLO para CPU Intel: previene sobrecalentamiento proactivamente.
  # (Si usas power-tlp en laptop, la doc de TLP sugiere desactivar thermald.)
  flake.nixosModules.power-intel = { ... }: {
    services.thermald.enable = lib.mkDefault true;
  };

  # Opcional: undervolting / límites de potencia en CPUs Intel desbloqueadas.
  # Precaución: en 12.ª gen+ móvil H y BIOS con Undervolt Protection activo, el voltaje está bloqueado;
  # en esos equipos solo funcionarán límites como p1/p2.
  flake.nixosModules.power-intel-undervolt = { ... }: {
    services.undervolt = {
      enable = true;
      useTimer = lib.mkDefault false;
      # Ejemplo (ajusta solo tras probar estabilidad en tu CPU exacto):
      # coreOffset = -50;
      # gpuOffset = -30;
      # uncoreOffset = -30;
      # p1 = { limit = 65; window = 28; };
      # p2 = { limit = 95; window = 2.4; };
    };
  };
}
