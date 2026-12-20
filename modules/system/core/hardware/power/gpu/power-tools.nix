{ ... }: {
  flake.nixosModules.power-tools = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      powertop   # `sudo powertop` para inspeccionar consumos y estados C/tunables
      lm_sensors # `sensors` / `sensors-detect` (temperaturas y ventiladores)
    ];
  };
}
