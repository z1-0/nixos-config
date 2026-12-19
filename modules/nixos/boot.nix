{
  boot.loader = {
    systemd-boot.enable = true;
    systemd-boot.configurationLimit = 3;
    efi.canTouchEfiVariables = true;
  };

  boot.tmp = {
    cleanOnBoot = true;
    useTmpfs = true;
  };
}
