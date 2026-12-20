{self, inputs, ...}: {
   flake.nixosConfigurations.host = inputs.nixpkgs.lib.nixosSystem {
     modules = with self.nixosModules; [
       patricio-configuration
       system
       audio-hdmi-avr
       #audio-rtp-sender
       patriciopc-graphical-imports
       home-manager {
         home-manager.users.patriciopc.imports = [
           self.homeModules.patricio-base
           self.homeModules.audio-tools
         ];
       }];
   };
}
