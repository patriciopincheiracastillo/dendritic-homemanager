{...}: {
  flake.nixosModules.experimental-features = {...}: {
    nix = {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        auto-optimise-store = true;
        # Other nix experimental settings
      };
    };
  };
}
