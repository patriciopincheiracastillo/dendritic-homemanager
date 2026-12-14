{self, ...}: { 
  #define flake par nixosModule "imports"
  flake.nixosModules.core-imports = {...}: {
       # Import sibling file
    imports = with self.nixosModules;  [
      user
      networking
      bootloader
      experimental-features      

      #prefacing file names with underscores means that
      #import tree will ignore them. You do not need to
      #preface files taht don't have a ".nix" ending
      ./_hardware-configuration.nix
      ];
    };
}
