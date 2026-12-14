{self, ...}: {
  flake.nixosModules.system = {pkgs, ...}: {
    imports = with self.nixosModules; [
      user
      networking
      bootloader
      imports
      experimental-features
      cleanup-settings
      sops
    ];
    enviroment.systemPackages = with pkgs; [ # Emergency programs for system rescue with access from 
                                             #  user and root
       # Version control
      git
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
