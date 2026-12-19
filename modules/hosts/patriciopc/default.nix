{self, inputs, ...}: {
   flake.nixosConfigurations.host = inputs.nixpkgs.lib.nixosSystem {
     modules = with self.nixosModules; [
       patricio-configuration
       system
       audio-roc-sender {
        # Reemplaza con la IP fija LAN (o futura IP de Tailscale) del HTPC
        custom.audio.roc.targetIp = "127.0.0.1";
       }
       home-manager {
         home-manager.users.patriciopc.imports = [
           self.homeModules.patricio-base
           self.homeModules.audio-tools
         ];
       }];
   };
}
