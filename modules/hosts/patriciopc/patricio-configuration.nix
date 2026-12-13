{...}: {
  flake.nixosModules.patricio-configuration = {...}: {
    nixpkgs.hostPlatform = "x86_64-linux";
    system.stateVersion = "26.11";
  };
}
