{ ... }: {
  flake.nixosModules.peripherals-ratbag = { ... }: {
    # Demonio requerido por Piper; sin él Piper falla con "Cannot connect to ratbagd"
    services.ratbagd.enable = true;
  };
}
