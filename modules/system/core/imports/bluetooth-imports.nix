{self, ...}: { 
  flake.nixosModules.bluetooth-imports = {...}: {
    imports = with self.nixosModules; [
      bluetooth
      bluetooth-blueman
      ];
    };
}
