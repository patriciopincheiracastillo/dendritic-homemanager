{...}: {
  flake.nixosModules.cleanup-settings = {...}: {
    nix = {
      settings = {
        #System cleanup settings
        
        gc = {
          automatic = true;
          dates = "weekly";
          option = "--delete-older-than 3-d";
        };
      };
    };
  };
}
