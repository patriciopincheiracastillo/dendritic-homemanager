{lib, ...}: {
flake.nixosModules.graphics-nvidia = { ... }: {
    hardware.graphics.enable = lib.mkDefault true;

    # Necesario incluso con open = true (el espacio de usuario de NVIDIA es privativo).
    # Si prefieres `nixpkgs.config.allowUnfreePredicate` con ["nvidia-x11" "nvidia-settings" "nvidia-persistenced"],
    # centralízalo en un único módulo porque no se fusiona automáticamente entre varios archivos.
    nixpkgs.config.allowUnfree = lib.mkDefault true;

    # Carga el driver de NVIDIA para X11 y Wayland
    services.xserver.videoDrivers = [ "nvidia" ];

    hardware.nvidia = {
      # True por defecto desde driver >= 535; explícito por claridad en Wayland
      modesetting.enable = lib.mkDefault true;

      # Obligatorio: true para Turing (RTX 20xx) o más reciente
      open = lib.mkDefault true;

      # Ramas soportadas: "stable" (default), "production", "beta", "legacy_580"
      branch = lib.mkDefault "stable";

      # Herramienta gráfica `nvidia-settings`
      nvidiaSettings = lib.mkDefault true;

      # Guarda la VRAM al suspender (por defecto en /tmp).
      # Ojo: si /tmp es tmpfs en RAM y la VRAM usada supera el espacio libre,
      # al reanudar puede quedar pantalla negra.
      powerManagement.enable = lib.mkDefault false;
      powerManagement.finegrained = lib.mkDefault false;
    };
  };
}
