{ lib, ... }: {
  flake.nixosModules.storage-smartd = { ... }: {
    services.smartd = {
      enable = lib.mkDefault true;
      # Equivale a DEVICESCAN; si prefieres fijar discos en el NAS, usa
      # `autodetect = false;` y `devices = [ { device = "/dev/disk/by-id/..."; } ];` (sin `-partX`).
      autodetect = lib.mkDefault true;

      # `-n standby,q` evita despertar HDDs en reposo (útil si algún día hay spin-down en el NAS).
      # Si más adelante configuras tu propio script con `-m -M exec /ruta/script`,
      # debes poner `notifications.{mail,wall,x11}.enable = false;` para evitar error de sintaxis.
      defaults.autodetected = lib.mkDefault "-a -n standby,q";
    };
  };
}
