{ inputs, ... }:
{
  imports = [ inputs.luciole.nixosModules.default ];

  programs.luciole.enable = true;

  # GVfs backs Trash and remote folders (sftp, smb, WebDAV).
  services.gvfs.enable = true;
}
