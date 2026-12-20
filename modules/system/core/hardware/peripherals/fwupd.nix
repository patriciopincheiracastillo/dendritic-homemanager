{ ... }: {
  flake.nixosModules.peripherals-fwupd = { ... }: {
    services.fwupd = {
      enable = true;
      # Si algún dispositivo concreto no debe gestionarse, excluye su GUID aquí:
      # daemonSettings.DisabledDevices = [ ];
    };
  };
}
