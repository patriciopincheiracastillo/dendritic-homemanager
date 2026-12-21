{ ... }: {
  # Nota: `smartmontools` y `parted` ya están en modules/system/core/default.nix,
  # y `lm_sensors` ya está en modules/system/core/hardware/power/gpu/power-tools.nix.
  flake.nixosModules.storage-tools = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      nvme-cli # Diagnóstico y mantenimiento de SSDs NVMe
      duf      # Uso de espacio en disco moderno (alternativa legible a `df`)
      iotop    # Identifica qué procesos hacen más E/S
      hdparm   # Inspección de parámetros ATA/SATA
    ];
  };
}
