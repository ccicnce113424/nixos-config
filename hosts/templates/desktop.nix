{ pkgs, ... }:
{
  imports = [
    ../modules/desktop.nix
    ../modules/cpu.nix
    ../modules/gpu.nix
    ../modules/locale.nix
  ];

  services.printing.drivers = with pkgs; [
    gutenprintBin
    hplipWithPlugin
  ];

  hardware.sane.extraBackends = with pkgs; [ hplipWithPlugin ];

  environment.systemPackages = with pkgs; [
    gutenprintBin
    hplipWithPlugin
  ];

  services.udev.extraRules = ''
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="2972", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="31b2", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="8030", TAG+="uaccess"
    SUBSYSTEM=="input", ATTRS{name}=="PC Speaker", ENV{DEVNAME}!="", TAG+="uaccess"
  '';

  boot.extraModprobeConfig = "options usb_storage quirks=13fd:0840:i\n";

  security.tpm2 = {
    enable = true;
    pkcs11.enable = true;
  };

  hardware.bluetooth.enable = true;
  services.hardware.bolt.enable = true;

  # services.solaar.enable = true;

  zramSwap = {
    enable = true;
    memoryPercent = 75;
  };
}
