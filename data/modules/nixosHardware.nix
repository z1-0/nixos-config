{ inputs, ... }:
{
  imports = [
    (inputs.nixpkgs + "/nixos/modules/installer/scan/not-detected.nix")
  ];

  hardware = {
    enableAllHardware = true;
    enableAllFirmware = true;
    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };
  };

  services.hardware.bolt.enable = true;
}
