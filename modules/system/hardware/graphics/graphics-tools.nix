{lib, ...}: {
flake.nixosModules.graphics-tools = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      drm_info        # Muestra conectores, `max bpc`, Colorspace, vrr_capable y modos
      v4l-utils       # Incluye `edid-decode` (en nixpkgs `edid-decode` es alias de `v4l-utils`)
      libva-utils     # Provee `vainfo` (perfiles de decodificación/codificación VA-API)
      vulkan-tools    # Provee `vulkaninfo`
      mesa-demos      # Provee `glxinfo`
      amdgpu_top      # Monitor en tiempo real para GPUs AMD
      nvtopPackages.amd
    ];
  };
}
}
