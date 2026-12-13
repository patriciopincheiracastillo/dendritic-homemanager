{self, inputs, ...}: {
   flake.nixosConfigurations.host = inputs.nixpkgs.lib.nixosSystem {
     modules = with self.nixosModules; [
       patricio-configuration
       system
       home-manager {
         home-manager.users.patriciopc.imports = [
           self.homeModules.patricio-base
         ];
       }];
   };
}
