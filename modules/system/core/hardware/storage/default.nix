{ lib, ... }: {
  flake.nixosModules.storage = { ... }: {
    # TRIM periódico para SSDs (recomendado por la Wiki de NixOS frente a la opción `discard`).
    # La Wiki de NixOS (julio de 2026) documenta que ya viene activo por defecto,
    # pero declararlo explícitamente deja tu intención controlada por host.
    services.fstrim = {
      enable = lib.mkDefault true;
      interval = lib.mkDefault "weekly";
    };
  };
}
