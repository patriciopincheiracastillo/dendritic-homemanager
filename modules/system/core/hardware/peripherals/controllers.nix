{ ... }: {
  flake.nixosModules.peripherals-controllers = { ... }: {
    # Reglas udev para Steam Controller, otros mandos compatibles y HTC Vive.
    # Nota: cuando actives programs.steam.enable = true, Steam ya habilita esta opción implícitamente.
    hardware.steam-hardware.enable = true;

    # Consolidados desde bluetooth/bluetooth-xbox.nix para no duplicarlos:
    hardware.xone.enable = true;        # Xbox One / Series por USB o dongle oficial Microsoft
    hardware.xpad-noone.enable = true;  # Xbox 360 / genéricos sin chocar con xone
    hardware.xpadneo.enable = true;     # Mandos Xbox por Bluetooth
  };
}
