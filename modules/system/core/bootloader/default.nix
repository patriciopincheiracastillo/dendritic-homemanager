{...}: {
   flake.nixosModules.bootloader = {pkgs, lib, ...}: {
     boot = {
       kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

       loader = {
         timeout = 2;
         efi = {
           canTouchEfiVariables = true;
         };
         grub = {
           efiSupport = true;
           device = "nodev";
         };
      };

      plymouth = {
        enable = true;
        theme = "catppuccin-mocha";
        themePackages = with pkgs; [
          # by default we would install all themes
          (catppuccin-plymouth.override {
            variant = "mocha";
          })
        ];
      }; 
    };
  };
}
