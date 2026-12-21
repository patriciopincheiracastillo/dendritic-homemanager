{ self, ... }: {
  flake.nixosModules.nas-storage-imports = { ... }: {
    imports = with self.nixosModules; [
      storage
      storage-zram
      storage-smartd
      storage-tools
      storage-zfs
      # storage-zfs-backups # Activa cuando ya tengas creado el pool y los datasets
    ];
  };
}
