{...}: {
  flake.nixosModules.cleanup-settings = {...}: {
    nix.gc = {
          automatic = true;
          dates = "weekly";
          options = "--delete-older-than 3d";
    };
  };
}
