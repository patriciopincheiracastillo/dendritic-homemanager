{ ... }: {
  flake.nixosModules.peripherals-openrgb = { pkgs, ... }: {
    services.hardware.openrgb = {
      enable = true;
      package = pkgs.openrgb-with-all-plugins;
      # Ajustado al CPU AMD detectado en tu _hardware-configuration.nix
      motherboard = "amd";
      # Opcional: puerto del servidor SDK y perfil en /var/lib/OpenRGB
      # server.port = 6742;
      # startupProfile = "mi-perfil";
    };

    environment.systemPackages = with pkgs; [
      openrgb-with-all-plugins
    ];

    # Si tras reconstruir no detecta placa base o RAM en AMD, prueba habilitar:
    # hardware.i2c.enable = true;
    # boot.kernelModules = [ "i2c-dev" "i2c-piix4" ];
  };
}
