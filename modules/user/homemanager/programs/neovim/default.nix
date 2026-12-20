{...}: {
  flake.homeModules.neovim = {pkgs, ...}: {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;

      extraPackages = with pkgs; [
         # base dependecies
        git
        ripgrep
        fd
        gcc
        gnumake
        unzip
        curl
        tree-sitter
         # LSPs
        nixd
        alejandra
        lua-language-server
        stylua
      ];
    };
    
    xdg.configFile."nvim" = {
      source = ./nvim;
      recursive = true;
    };

    xdg.configFile."nvim/lua/plugins/disable-mason.lua".text = ''
      return {
        {"mason-org/mason.nvim", enabled = false},
        {"mason-org/mason-lspconfig.nvim", enabled = false},
      }
    '';
  };
}
