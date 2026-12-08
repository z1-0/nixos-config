{ inputs, pkgs, ... }:
let
  username = inputs.self.lib.srcTree.data.profile.content.name;
in
{
  networking.firewall.trustedInterfaces = [ "virbr0" ];
  users.groups.libvirtd.members = [ username ];

  programs.virt-manager.enable = true;

  environment = {
    sessionVariables.OSINFO_SYSTEM_DIR = "${pkgs.osinfo-db}/share/osinfo";

    systemPackages = with pkgs; [
      dnsmasq # exec 'virsh net-autostart default'
      libosinfo
      osinfo-db
      virt-viewer
    ];
  };

  virtualisation = {
    spiceUSBRedirection.enable = true;
    libvirtd = {
      enable = true;
      qemu.vhostUserPackages = [ pkgs.virtiofsd ];
    };
  };
}
