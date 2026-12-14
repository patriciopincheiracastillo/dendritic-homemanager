{...}: {
  flake.nixosModules.cleanup-settings = {...}: {
    nix.gc = {
          automatic = true;
          dates = "weekly";
          option = "--delete-older-than 3-d";
    };
  };
}
