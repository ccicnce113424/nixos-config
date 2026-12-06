{ pkgs, ... }:
{
  imports = [
    ./nix.nix
    ./diff-tools.nix
    ./rust.nix
    ./git.nix
    ./jujutsu.nix
    ./zed.nix
    ./web.nix
    ./agents.nix
  ];
  home.packages = builtins.attrValues {
    inherit (pkgs)
      just
      gh
      shellcheck
      ;
  };
}
