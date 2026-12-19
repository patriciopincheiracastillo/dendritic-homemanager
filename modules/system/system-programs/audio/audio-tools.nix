{ lib, ... }: {
# 4. Utilidades de usuario para Home Manager (PC)
  flake.homeModules.audio-tools = { pkgs, ... }: {
    home.packages = with pkgs; [
      lxqt.pavucontrol-qt # Control de perfiles (A2DP, Pro Audio) acorde a Qt/Plasma 6
      easyeffects    # Ecualización y procesamiento DSP
      qpwgraph       # Patchbay gráfico para enrutar nodos en PipeWire
    ];
  };
}
