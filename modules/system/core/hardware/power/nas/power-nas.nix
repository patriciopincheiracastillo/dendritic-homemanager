{ lib, ... }: {
  flake.nixosModules.power-nas = { ... }: {
    # Prioriza bajo consumo en reposo para un servidor encendido 24/7
    powerManagement = {
      enable = false;
      cpuFreqGovernor = lib.mkDefault "powersave";
    };

    # Impide suspensión/hibernación automática
    systemd.targets = {
      sleep.enable = false;
      suspend.enable = false;
      hibernate.enable = false;
      hybrid-sleep.enable = false;
    };
  };
}
