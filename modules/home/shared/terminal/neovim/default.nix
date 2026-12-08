{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    sideloadInitLua = true;

    extraLuaPackages =
      luaPkgs: with luaPkgs; [
        lua
        lua-lsp
        luarocks
      ];
  };

  programs = {
    gcc.enable = true;
    bun.enable = true;
    stylua.enable = true;
  };

  home.packages = with pkgs; [
    markdownlint-cli2
    nixd
    nixfmt
    nodejs
    prettier
    python3
    shfmt
    statix
    taplo
    tree-sitter
  ];

  xdg.configFile."nvim" = {
    source = ./nvim;
    recursive = true;
  };
}
