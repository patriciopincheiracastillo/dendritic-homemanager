{inputs, ...}: {
   flake.nixosModules.sops = {config, ...}: {
     imports = [inputs.sops-nix.nixosModules.sops];
     
     services.openssh.enable = true;

 
     sops = {
       defaultSopsFile = ./secrets/secrets.yaml;
       age.sshKeyPaths = ["/etc/ssh/ssh_host_ed25519_key"];

      # declare the secrets yuo want to extract to /run/secrets/
       secrets.user_password_hash = {
         neededForUsers = true;
       };
     };
   };
}
