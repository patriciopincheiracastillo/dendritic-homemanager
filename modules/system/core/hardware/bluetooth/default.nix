{lib, ...}: {
# 1. Base de Bluetooth (compartida entre PC y HTPC; no se importa en el NAS)
  flake.nixosModules.bluetooth = { ... }: {
    hardware.bluetooth = {
      enable = lib.mkDefault true;
      # Ya es `true` por defecto en NixOS; se deja explícito para poder cambiarlo por host si hiciera falta
      powerOnBoot = lib.mkDefault true;

      # Configuración declarativa de /etc/bluetooth/main.conf
      settings = {
        General = {
          # Permite reportar el nivel de batería de dispositivos conectados en adaptadores compatibles
          # (por defecto en BlueZ es `false`)
          Experimental = lib.mkDefault true;

          # Acelera la reconexión de dispositivos a costa de mayor consumo energético
          # (cómodo en PC de escritorio y HTPC; en laptop conviene dejarlo en `false`)
          FastConnectable = lib.mkDefault true;

          # --- Opciones de respaldo si experimentas problemas puntuales ---
          # Si sufres cortes frecuentes de audio BT (la wiki de NixOS lo documenta como workaround,
          # pero restringe el controlador a ese transporte):
          # ControllerMode = "bredr";

          # Si un mando (p. ej. Xbox Series X/S) o ratón antiguo entra en bucle de desconexión/re-emparejamiento:
          # Privacy = "device";
          # JustWorksRepairing = "always";
        };

        Policy = {
          # Enciende automáticamente los controladores presentes al arranque o conectados después
          # (por defecto en BlueZ es `true`)
          AutoEnable = lib.mkDefault true;
        };
      };

      # Configuración opcional de /etc/bluetooth/input.conf (valores por defecto de BlueZ indicados abajo)
       input = {
         General = {
           IdleTimeout = 0;           # Segundos antes de desconectar por inactividad (0 = deshabilitado)
           UserspaceHID = true;       # `false` usa HIDP del kernel; `persist` mantiene UHID (solo teclados)
           ClassicBondedOnly = true;  # Pon `false` solo si un ratón antiguo no soporta cifrado/bonding
           LEAutoSecurity = true;
         };
       };
    };
  };
}
