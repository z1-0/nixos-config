{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    wl-clipboard
    luciole
  ];

  # GVfs backs Trash and remote folders (sftp, smb, WebDAV).
  services.gvfs.enable = true;
}
