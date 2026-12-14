{inputs, ...}: {
   flake.nixosModules.sops = {config, ...}: {
     imports = [inputs.sops-nix.nixosModules.sops];
     
     sops = {
       defaultSopsFile = ../../../secrets/secrets.yaml;
       age.keyFile = "/var/lib/sops-nix/key.txt";

      # declare the secrets yuo want to extract to /run/secrets/
       secrets.user_password_hash = {
         neededForUsers = true;
       };
     };
   };
}
