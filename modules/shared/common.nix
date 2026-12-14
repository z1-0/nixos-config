{ pkgs, ... }:
{
  time.timeZone = "Asia/Shanghai";

  environment = {
    localBinInPath = true;
    pathsToLink = [ "/share/zsh" ];
    systemPackages = with pkgs; [
      file
      lsof
      nvi
      openssl
      tree
      wget
    ];
  };

  programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
}
