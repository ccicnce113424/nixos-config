{
  patchedNixpkgs = {
    pins = {
    };
    overridePackagesFromMv = _mv: {
    };
  };
  flake = {
    nixosModules.nixos-tweaks =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          ccic-hello
        ];

        system.replaceDependencies.replacements = [
        ];

        boot.kernelPatches = [
        ];
      };
    overlays.nixos-tweaks = _finalPkgs: prevPkgs: {
      # KWin 6.8.3 misses a lid that is already closed at startup (KDE bug 528936, fixed in 6.8.4)
      kdePackages = prevPkgs.kdePackages.overrideScope (
        _kdeFinal: kdePrev: {
          kwin = kdePrev.kwin.overrideAttrs (old: {
            patches = (old.patches or [ ]) ++ [
              (prevPkgs.fetchpatch2 {
                url = "https://github.com/KDE/kwin/commit/47f038220448a57e3b071b9d1d70c835e7387128.patch?full_index=1";
                hash = "sha256-cXHQzYETiJxFaL5EQkQKxhMRMtU9M2ioJBsJyG+neZo=";
              })
            ];
          });
        }
      );
    };
  };
}
