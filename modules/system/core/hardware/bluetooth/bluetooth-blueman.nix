{lib, ...}: {
#    KDE Plasma 6 ya incluye su propia integración gráfica (`bluedevil`), así que no hace falta para uso diario.
  #    Blueman convive sin problemas con Plasma y sirve para depurar (muestra MAC, fuerza de señal y potencia TX).
  flake.nixosModules.bluetooth-blueman = { ... }: {
    services.blueman.enable = true;
  };
}
