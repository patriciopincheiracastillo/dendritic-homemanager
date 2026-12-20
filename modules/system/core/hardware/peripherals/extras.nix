# modules/system/core/hardware/peripherals/extras.nix
{ ... }: {
  flake.nixosModules.peripherals-qmk = { ... }: {
    # Acceso sin root al firmware de teclados QMK
    hardware.keyboard.qmk.enable = true;
  };

  flake.nixosModules.peripherals-zsa = { ... }: {
    # Reglas udev para teclados ZSA (ErgoDox EZ, Planck EZ, Moonlander)
    hardware.keyboard.zsa.enable = true;
  };

  flake.nixosModules.peripherals-wooting = { ... }: {
    hardware.wooting.enable = true;
  };

  flake.nixosModules.peripherals-openrazer = { ... }: {
    hardware.openrazer = {
      enable = true;
      users = [ "patriciopc" ];
    };
  };

  flake.nixosModules.peripherals-input-remapper = { ... }: {
    services.input-remapper.enable = true;
  };
}
