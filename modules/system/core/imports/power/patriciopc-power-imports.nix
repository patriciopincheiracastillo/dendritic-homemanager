{ self, ... }: {
  flake.nixosModules.patriciopc-power-imports = { ... }: {
    imports = with self.nixosModules; [
      power
      power-ppd           # Cambia por `power-tuned` si prefieres perfiles avanzados
      power-amd
      power-gpu-lact
      power-coolercontrol # Descomenta si vas a definir curvas de ventiladores
      # power-amd-smu       # Solo si necesitas exponer SMU en runtime (mejor Curve Optimizer en BIOS)
      power-tools
    ];
  };
}
