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
    overlays.nixos-tweaks = finalPkgs: prevPkgs: {
      dxvk-w64 = prevPkgs.dxvk-w64.overrideAttrs (prev: {
        depsBuildBuild = prev.depsBuildBuild ++ [
          finalPkgs.hwdata
          finalPkgs.pkg-config
        ];
      });
      dxvk-w32 = prevPkgs.dxvk-w32.overrideAttrs (prev: {
        depsBuildBuild = prev.depsBuildBuild ++ [
          finalPkgs.hwdata
          finalPkgs.pkg-config
        ];
      });
    };
  };
}
