{lib, ...}: {
#    (Si usas el dongle inalámbrico oficial de Microsoft o cable USB, corresponde `hardware.xone.enable = true;`
  #     en peripherals.nix / gaming.nix, no xpadneo)
flake.nixosModules.bluetooth-xbox = { ... }: {
    hardware.xpadneo.enable = true;
    hardware.xone.enable = true;
    hardware.xpad-noone.enable = true;
  };
}
