{...}: {
  flake.nixosModules.patricio-configuration = {...}: {
    imports = [ ./_hardware-configuration.nix ];
    fileSystems = {
      "/".options = [ "noatime" ];
      "/home".options = [ "noatime" ];
    };
    nixpkgs.hostPlatform = "x86_64-linux";
    system.stateVersion = "26.11";
  };
}
