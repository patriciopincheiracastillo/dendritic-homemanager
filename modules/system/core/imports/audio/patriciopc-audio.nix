{self, ...}: { 
  #define flake par nixosModule "imports"
  flake.nixosModules.patriciopc-audio = {...}: {
       # Import sibling file
    imports = with self.nixosModules;  [
      audio
       audio-hdmi-avr
       #audio-rtp-sender
      ];
    };
}
