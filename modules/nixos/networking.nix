{
  networking = {
    dhcpcd.enable = false;
    firewall.enable = true;
    networkmanager.enable = true;
  };

  boot.initrd.systemd.network.wait-online.enable = false;

  systemd.services.NetworkManager-wait-online.enable = false;
}
