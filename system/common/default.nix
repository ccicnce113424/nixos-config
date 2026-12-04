{ ... }:
{
  imports = [
    ./kernel.nix
    ./tweaks.nix
  ];

  system.stateVersion = "27.05";
}
