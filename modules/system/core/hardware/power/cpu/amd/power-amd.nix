{ lib, ... }: {
  flake.nixosModules.power-amd = { ... }: {
    # Con linuxPackages_latest (bootloader/default.nix), amd_pstate en modo activo (EPP)
    # suele activarse solo en CPUs Zen compatibles. Si `scaling_driver` reporta `acpi-cpufreq`,
    # descomenta esta línea:
    # boot.kernelParams = [ "amd_pstate=active" ];
  };

  # Opcional: expone la SMU de Ryzen (/sys/kernel/ryzen_smu_drv/) para herramientas de Curve Optimizer.
  # Advertencia: fuera de especificaciones no cubre garantía y los ajustes se borran al reiniciar.
  # Para undervolting diario persistente, prefiere PBO Curve Optimizer en BIOS.
  flake.nixosModules.power-amd-smu = { ... }: {
    hardware.cpu.amd.ryzen-smu.enable = true;
  };
}
