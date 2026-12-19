{ inputs, ... }:
let
  username = inputs.self.lib.srcTree.data.profile.content.name;
in
{
  i18n.defaultLocale = "zh_CN.UTF-8";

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
}
