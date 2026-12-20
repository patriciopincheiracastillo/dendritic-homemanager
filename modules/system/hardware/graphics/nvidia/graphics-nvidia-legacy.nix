{lib, ...}: {
#     Impórtalo junto con `graphics-nvidia` (aprovecha lib.mkDefault del módulo base).
flake.nixosModules.graphics-nvidia-legacy = { ... }: {
    hardware.nvidia = {
      branch = "legacy_580";
      open = false;
    };
  };
}
