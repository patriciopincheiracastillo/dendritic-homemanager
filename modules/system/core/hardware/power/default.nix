{ lib, ... }: {
  flake.nixosModules.power = { ... }: {
    # Habilita suspensión/hibernación estándar de NixOS; compatible con el resto de módulos.
    powerManagement.enable = lib.mkDefault true;
  };
}
