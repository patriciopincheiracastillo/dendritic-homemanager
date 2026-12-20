{lib, ...}: {
flake.nixosModules.graphics-intel-arc-i915 = { ... }: {
    hardware.enableRedistributableFirmware = true;
    boot.kernelParams = [ "i915.enable_guc=3" ];
  };
}
