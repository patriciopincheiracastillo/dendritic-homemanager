{ lib, ... }: {
  flake.nixosModules.storage-zfs = { pkgs, ... }: {
    # OpenZFS requiere mantenerse en el kernel LTS por defecto de NixOS.
    # Sobrescribe `lib.mkDefault pkgs.linuxPackages_latest` de bootloader/default.nix.
    boot.kernelPackages = pkgs.linuxPackages;

    boot.supportedFilesystems.zfs = true;

    boot.zfs = {
      forceImportRoot = lib.mkDefault false;
      forceImportAll = lib.mkDefault false;
      # Default de NixOS para encontrar discos de forma estable entre reinicios
      devNodes = lib.mkDefault "/dev/disk/by-id";
      # Cuando crees tu pool de datos (ej. "tank"), decláralo en el módulo del host NAS:
      # extraPools = [ "tank" ];
    };

    # Límite opcional del ARC en bytes (ejemplo de la Wiki de NixOS: 12 GiB = 12 * 1024^3).
    # Ajústalo en el host del NAS según su RAM total.
    # boot.kernelParams = [ "zfs.zfs_arc_max=12884901888" ];

    services.zfs = {
      # Scrub mensual (default en nixpkgs) para detectar y reparar corrupción silenciosa
      autoScrub = {
        enable = lib.mkDefault true;
        interval = lib.mkDefault "monthly";
      };

      # TRIM periódico para pools sobre SSD (default `true` en nixpkgs; timer `zpool-trim`)
      trim = {
        enable = lib.mkDefault true;
        interval = lib.mkDefault "weekly";
      };

      # Notificaciones de eventos ZFS (ZED).
      # `enableMail = true;` requiere `services.mail.sendmailSetuidWrapper.enable = true;`
      # o un mailer configurado (ej. msmtp). Actívalo cuando definas alertas de correo en el NAS.
      # zed = {
      #   enableMail = true;
      #   settings = {
      #     ZED_EMAIL_ADDR = [ "root" ];
      #     ZED_NOTIFY_VERBOSE = true;
      #     ZED_SCRUB_AFTER_RESILVER = true;
      #   };
      # };
    };
  };
}
