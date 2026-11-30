{ ... }:
{
  imports = [
    ./kernel.nix
    ./tweaks.nix
  ];

  system.stateVersion = "26.11";
}
