{lib, ...}: {
flake.homeModules.bluetooth-tools = { pkgs, ... }: {
    # bluetui no tiene módulo `programs.bluetui` dedicado en Home Manager (bluetuith sí),
    # así que se instala directamente desde nixpkgs.
    # Nota: `pavucontrol-qt` (para cambiar perfiles A2DP) ya viene incluido en `audio-tools`.
    home.packages = with pkgs; [
      bluetui
    ];

    # Opcional: reenvía botones multimedia (play/pausa/siguiente) de audífonos BT vía MPRIS2.
    # La wiki de NixOS advierte que con PipeWire + WirePlumber puede ser innecesario o causar problemas
    # en algunos equipos, así que déjalo comentado salvo que tus audífonos no respondan.
    # services.mpris-proxy.enable = true;
  };
}
