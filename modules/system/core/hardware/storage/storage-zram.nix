{ lib, ... }: {
  flake.nixosModules.storage-zram = { ... }: {
    zramSwap = {
      enable = lib.mkDefault true;
      algorithm = lib.mkDefault "zstd";    # Default en NixOS
      memoryPercent = lib.mkDefault 50;    # Default: hasta 50 % de RAM sin comprimir
      priority = lib.mkDefault 100;        # Default es 5; 100 asegura prioridad sobre swap en disco
    };

    # Valores recomendados por ArchWiki para zram.
    # No mezcles zramSwap con zswap.
    boot.kernel.sysctl = {
      "vm.swappiness" = lib.mkDefault 180;
      "vm.watermark_boost_factor" = lib.mkDefault 0;
      "vm.watermark_scale_factor" = lib.mkDefault 125;
      "vm.page-cluster" = lib.mkDefault 0;
    };
  };
}
