{...}: {
flake.nixosModules.graphics-intel-tools = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      intel-gpu-tools     # Provee `intel_gpu_top`
      nvtopPackages.intel # Monitor interactivo de GPU Intel
    ];
  };
}
