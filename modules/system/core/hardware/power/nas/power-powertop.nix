{ ... }: {
  # Aplica auto-tune al arranque (runtime PM en USB/PCIe).
  # Precaución: en PC/HTPC puede suspender ratones/teclados USB tras unos segundos sin uso.
  flake.nixosModules.power-powertop = { ... }: {
    powerManagement.powertop.enable = true;
  };
}
