{self, ...}: { 
  #define flake par nixosModule "imports"
  flake.nixosModules.patriciopc-graphical-imports = {...}: {
       # Import sibling file
    imports = with self.nixosModules;  [
      graphics
      graphics-tools
      graphics-amd
      graphics-amd-hdmi21
      ];
    };
}
