{...}: {
   flake.nixosModules.user = {config, lib,  ...}: {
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
     
     virtualisation.vmVariant = {
       users.mutableUsers = lib.mkForce false;
      users.users.patriciopc = {
        hashedPasswordFile = lib.mkForce null;
        password = "123";
# Obtienes su clave age con ''nix-shell -p ssh-to-age --run "cat /etc/ssh/ssh_host_ed25519_key.pub | ssh-to-age"'', la añades a .sops.yaml y corres sops updatekeys modules/system/system-programs/sops/secrets/secrets.yaml desde un equipo autorizado (o temporalmente con tu llave personal).

# Ejecutas sudo nixos-rebuild switch --flake .#host y todo queda funcionando sin copiar manualmente /var/lib/sops-nix/key.txt
       };
     };
   };
}
