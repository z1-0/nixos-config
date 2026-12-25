{ inputs, ... }:
{
  imports = [
    (inputs.nixpkgs + "/nixos/modules/installer/scan/not-detected.nix")
  ];

  hardware = {
    enableAllFirmware = false;
    enableAllHardware = true;
    enableRedistributableFirmware = true;
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
  };

  services.hardware.bolt.enable = true;
}
