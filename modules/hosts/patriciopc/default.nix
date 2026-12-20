{self, inputs, ...}: {
   flake.nixosConfigurations.patriciopc = inputs.nixpkgs.lib.nixosSystem {
     modules = with self.nixosModules; [
       patricio-configuration
       system
       audio-hdmi-avr
       #audio-rtp-sender
       patriciopc-graphical-imports
       bluetooth-imports
       patriciopc-peripherals-imports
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
