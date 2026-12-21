{ self, ... }: {
  flake.nixosModules.htpc-storage-imports = { ... }: {
    imports = with self.nixosModules; [
      storage
      storage-automount
      storage-zram
      storage-smartd
      storage-tools
    ];
  };
}
