{...}: {
   flake.nixosModules.user = {config, ...}: {
     users.users.patriciopc = {
       isNormalUser = true;
       home = "/home/patriciopc";
       hashedPasswordFile = config.sops.secrets.user_password_hash.path;
       extraGroups = [
         "root"
         "Wheel"
         "networkmanager"
         ];
       };
     };
}
