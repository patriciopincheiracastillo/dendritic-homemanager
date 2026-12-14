{self, ...}: {
  flake.nixosModules.system = {pkgs, ...}: {
    imports = with self.nixosModules; [
      core-imports
      system-settings
      system-imports
    ];
    environment.systemPackages = with pkgs; [ # Emergency programs for system
rescue with access from 
                                             #  user and root. Programs comented are activated in 
                                             #  thier respective default.nix document 
       # Version control
      #git
      age
      sops

       # text editors
      vim
      nano

       # Red conection diagnostics
      curl
      wget
      dig
      nmap

       # system diagnostics
     htop
     pciutils
     usbutils
     parted
     smartmontools
     unzip
     zip
    ];
  };
}
