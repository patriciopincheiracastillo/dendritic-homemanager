{lib, ...}: {
#     No la importes junto con `graphics-intel` para no colisionar LIBVA_DRIVER_NAME.
  flake.nixosModules.graphics-intel-legacy = { config, pkgs, ... }: {
    hardware.graphics = {
      enable = lib.mkDefault true;

      extraPackages = with pkgs; [
        intel-vaapi-driver # VA-API legado (LIBVA_DRIVER_NAME = "i965")
      ];

      extraPackages32 = lib.optionals config.hardware.graphics.enable32Bit [
        pkgs.pkgsi686Linux.intel-vaapi-driver
      ];
    };

    environment.sessionVariables = {
      LIBVA_DRIVER_NAME = "i965";
    };
  };
}
