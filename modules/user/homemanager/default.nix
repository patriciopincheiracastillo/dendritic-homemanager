{inputs, ...}: {
  flake.nixosModules.home-manager = {
    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
    };
  };

  # config of patriciopc
  flake.homeModules.patricio-base = {pkgs, lib,  ...}: {
    home.username = lib.mkDefault  "patriciopc";
    home.homeDirectory = lib.mkDefault  "/home/patriciopc";
    home.stateVersion = "26.11";

    programs.home-manager.enable = true;

    home.packages = with pkgs; [
      #  My user Pkgs
      neovim
      fastfech
    ];
  };
}
