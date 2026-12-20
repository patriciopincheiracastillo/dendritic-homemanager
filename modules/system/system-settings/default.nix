{self, ...}: { 
  flake.nixosModules.system-settings = {...}: {
    imports = with self.nixosModules; [
      cleanup-settings
      licences-config
      ];
    };
}
