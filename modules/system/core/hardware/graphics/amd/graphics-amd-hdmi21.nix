{lib, ...}:{
#    Úsalo solo si conectas un televisor o AVR HDMI 2.1 antes de pasar a Linux 7.4+.
  flake.nixosModules.graphics-amd-hdmi21 = { pkgs, ... }: {
    # En NixOS 26.11, linuxPackages_latest usa kernel 7.3.x (el default es 6.18).
    # Cuando nixpkgs actualice linuxPackages_latest a Linux 7.4+, elimina `boot.kernelParams`
    # porque FRL, FreeSync, HDMI VRR y ALLM vendrán activos por defecto.
    boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
    boot.kernelParams = [ "amdgpu.dcfeaturemask=0x402" ];
  };
}
