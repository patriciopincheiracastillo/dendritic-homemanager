{ lib, ... }: {
  # Base para montaje de discos internos/USB desde el entorno gráfico
  flake.nixosModules.storage-automount = { ... }: {
    services.udisks2.enable = lib.mkDefault true;
  };

  # Opcional: actívalo solo si usas gestores o apps GTK que requieran GVfs
  flake.nixosModules.storage-gvfs = { ... }: {
    services.gvfs.enable = true;
  };

  # Opcional: útil en gestores de ventanas sin automontaje propio (usa `udevil --monitor`).
  # Precaución: puede provocar montajes duplicados si el escritorio ya automonta (nixpkgs#48324).
  flake.nixosModules.storage-devmon = { ... }: {
    services.devmon.enable = true;
  };
}
