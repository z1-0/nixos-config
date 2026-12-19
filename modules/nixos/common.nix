{ inputs, ... }:
let
  username = inputs.self.lib.srcTree.data.profile.content.name;
in
{
  i18n.defaultLocale = "zh_CN.UTF-8";

  networking = {
    dhcpcd.enable = false;
    firewall.enable = true;
    networkmanager.enable = true;
  };

  users.users.${username}.extraGroups = [
    "wheel"
    "audio"
    "video"
    "kvm"
    "networkmanager"
  ];

  services = {
    envfs.enable = true;
    fwupd.enable = true;
    power-profiles-daemon.enable = true;
    resolved.enable = true;
    udisks2.enable = true;
    upower.enable = true;
  };

  systemd.oomd = {
    enableRootSlice = true;
    enableUserSlices = true;
  };
}
