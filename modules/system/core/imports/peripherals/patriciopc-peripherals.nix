{self, ...}: { 
  #define flake par nixosModule "imports"
  flake.nixosModules.patriciopc-peripherals-imports = {...}: {
       # Import sibling file
    imports = with self.nixosModules;  [
       peripherals-controllers
       peripherals-fwupd
       peripherals-logitech
       peripherals-ratbag
       #peripherals-openrgb
       #peripherals-qmk
       #peripherals-zsa
       peripherals-wooting
       #peripherals-openrazer
       peripherals-input-remapper
      ];
    };
}
