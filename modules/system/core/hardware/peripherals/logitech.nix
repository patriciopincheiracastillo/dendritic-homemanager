{ ... }: {
  flake.nixosModules.peripherals-logitech = { ... }: {
    # Instala pkgs.ltunify y las reglas udev (pkgs.logitech-udev-rules)
    # para receptores Unifying / Lightspeed / Nano, cable USB o Bluetooth
    hardware.logitech.wireless.enable = true;

    # Reemplaza a hardware.logitech.wireless.enableGraphical en nixos-unstable
    programs.solaar = {
      enable = true;
      # Opcional: levanta el servicio systemd de usuario para Solaar
      userService.enable = true;
    };
  };
}
