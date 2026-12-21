{self, inputs, ...}: {
   flake.nixosConfigurations.patriciopc = inputs.nixpkgs.lib.nixosSystem {
     modules = with self.nixosModules; [
       patricio-configuration
       system
       patriciopc-audio
       patriciopc-graphical-imports
       bluetooth-imports
       patriciopc-peripherals-imports
       patriciopc-power-imports
       patriciopc-storage-imports
       home-manager {
         home-manager.users.patriciopc.imports = [
           self.homeModules.patricio-base
           self.homeModules.audio-tools
           self.homeModules.bluetooth-tools
           self.homeModules.peripherals-tools
         ];
       }];
   };
}
