{ ... }: {
  flake.homeModules.peripherals-tools = { pkgs, ... }: {
    home.packages = with pkgs; [
      piper      # Interfaz gráfica para ratones compatibles con ratbagd
      libratbag  # Utilidades de libratbag
    ];
  };
}
