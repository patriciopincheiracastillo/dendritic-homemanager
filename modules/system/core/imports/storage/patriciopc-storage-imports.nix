{ self, ... }: {
  flake.nixosModules.patriciopc-storage-imports = { ... }: {
    imports = with self.nixosModules; [
      storage
      storage-automount
      # storage-gvfs   # Descomenta solo si usas apps GTK que lo necesiten
      storage-zram
      storage-smartd
      storage-tools
    ];
  };
}
