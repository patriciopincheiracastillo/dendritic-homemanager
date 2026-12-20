{...}: {
  flake.nixosModules.patricio-configuration = {...}: {
    imports = [ ./_hardware-configuration.nix ];
    nixpkgs.hostPlatform = "x86_64-linux";
    system.stateVersion = "26.11";
  };
}
