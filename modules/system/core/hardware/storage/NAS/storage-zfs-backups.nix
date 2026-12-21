{ lib, ... }: {
  # Prefiere `sanoid` + `syncoid` frente a `services.zfs.autoSnapshot`
  # porque centraliza políticas por dataset y replica por SSH con `zfs send/receive`.
  flake.nixosModules.storage-zfs-backups = { ... }: {
    services.sanoid = {
      enable = lib.mkDefault true;
      # interval = "hourly"; # Default en nixpkgs

      templates.nas-default = {
        hourly = 24;
        daily = 30;
        monthly = 6;
        autosnap = true;
        autoprune = true;
      };

      # Declara tus datasets reales en el host NAS cuando el pool exista:
      # datasets."tank/data" = {
      #   use_template = [ "nas-default" ];
      #   recursive = true;
      # };
    };

    # Cuando tengas un destino de respaldo remoto, configura `services.syncoid` en el host NAS.
  };
}
