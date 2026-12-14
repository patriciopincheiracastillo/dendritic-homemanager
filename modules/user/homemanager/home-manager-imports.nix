{self, ...}: { 
  #define flake par nixosModule "imports"
  flake.homeModules.home-manager-imports = {...}: {
       # Import sibling file
    imports = with self.homeModules;  [
      neovim
      
    ];
  };
}
