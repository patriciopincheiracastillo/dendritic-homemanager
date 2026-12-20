{...}: {
flake.nixosModules.licences-config = {...}: {
  nixpkgs.config.allowUnfree = true;
  };
}
