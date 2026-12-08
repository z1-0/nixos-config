{
  lib,
  osConfig,
  pkgs,
  ...
}:
{
  home = {
    shell.enableZshIntegration = true;
    shell.enableBashIntegration = false;

    shellAliases = {
      cat = "bat";
    }
    # Remove built-in l/ll/ls aliases to prevent them from shadowing eza.
    // lib.removeAttrs osConfig.environment.shellAliases [
      "l"
      "ll"
      "ls"
    ];

    packages = with pkgs; [
      chafa
      ffmpeg
      imagemagick
      lazyjournal
      poppler-utils
      resvg

      lhasa
      lzop
      p7zip
      rar
      unzip
      zip
    ];
  };

  programs = {
    atool.enable = true;
    bat.enable = true;
    fd.enable = true;
    fzf.enable = true;
    jq.enable = true;
    ripgrep.enable = true;
    zoxide.enable = true;

    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    eza = {
      enable = true;
      colors = "auto";
      git = true;
    };

    yazi = {
      enable = true;
      shellWrapperName = "y";
      package = pkgs.yazi.override { _7zz = pkgs._7zz-rar; }; # Support for RAR extraction
      initLua = ''
        require("session"):setup {
          sync_yanked = true,
        }
      '';
    };
  };
}
