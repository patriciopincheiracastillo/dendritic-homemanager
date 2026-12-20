{ ... }: {
  # Recomendado si solo buscas integración simple con Plasma 6 / GNOME / Gamescope.
  flake.nixosModules.power-ppd = { ... }: {
    services.power-profiles-daemon.enable = true;
  };
}
