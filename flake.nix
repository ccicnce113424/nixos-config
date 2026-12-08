rec {
  description = "My NixOS configuration";

  # Sources
  inputs = {
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur = {
      url = "github:nix-community/NUR";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
      };
    };
    nix-gaming = {
      url = "github:fufexan/nix-gaming";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
        flake-compat.follows = "";
      };
    };
    nix-packages = {
      url = "github:ccicnce113424/nix-packages";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
        treefmt-nix.follows = "treefmt-nix";
        nvfetcher.inputs.flake-utils.inputs.systems.follows = "systems";
        nix-github-actions.follows = "";
      };
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # solaar = {
    #   url = "https://flakehub.com/f/Svenum/Solaar-Flake/*";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    nix-github-actions = {
      url = "github:nix-community/nix-github-actions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    llm-agents = {
      url = "github:numtide/llm-agents.nix";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
        systems.follows = "systems";
      };
    };
    nixcord = {
      url = "github:4evy/nixcord";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        nixpkgs-packages.follows = "nixpkgs";
        nixpkgs-ci.follows = "";
        treefmt-nix.follows = "treefmt-nix";
      };
    };
    flake-registry = {
      url = "github:NixOS/flake-registry";
      flake = false;
    };
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    multiverse.url = "github:fzakaria/nixpkgs-multiverse";
    flake-compat.url = "https://git.lix.systems/lix-project/flake-compat/archive/main.tar.gz";

    # agent skills
    agent-skills = {
      url = "github:Kyure-A/agent-skills-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    humanizer = {
      url = "github:blader/humanizer";
      flake = false;
    };
    humanizer-zh = {
      url = "github:op7418/humanizer-zh";
      flake = false;
    };
    awesome-copilot = {
      url = "github:github/awesome-copilot";
      flake = false;
    };
    jujutsu-workflow-skill = {
      url = "github:netresearch/jujutsu-workflow-skill";
      flake = false;
    };
    technical-documentation-skill = {
      url = "github:dsebastien/technical-documentation-skill";
      flake = false;
    };

    # not used directly
    systems.url = "github:nix-systems/default";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      debug = true;
      _module.args = { inherit nixConfig; };
      imports = [
        ./lib/flake-module.nix
        ./modules/flake-module.nix
        ./pkgs/flake-module.nix
        ./hosts/flake-module.nix
        ./treefmt.nix
        ./livecd.nix
        ./nixpkgs.nix
        ./github-actions.nix
      ];
      perSystem =
        { pkgs, ... }:
        {
          devShells.default = pkgs.callPackage ./devshell.nix { };
        };
    };

  nixConfig = {
    trusted-users = [ "@wheel" ];
    extra-experimental-features = [
      "nix-command"
      "flakes"
    ];
    accept-flake-config = true;
    extra-substituters = [
      "https://nix-community.cachix.org"
      "https://cache.nixos-cuda.org"

      "https://cache.numtide.com"

      "https://nix-gaming.cachix.org"
      "https://ccicnce113424.cachix.org"
      "https://chillcicada.cachix.org"
      "https://rycee.cachix.org"
      "https://xddxdd.cachix.org"
      "https://mio.cachix.org/"

      # "https://cache.garnix.io"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="

      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="

      "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
      "ccicnce113424.cachix.org-1:OWV4fSkx7o7TinVCSD98zPG8udShCIjhyaAdOIRNetw="
      "chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU="
      "rycee.cachix.org-1:TiiXyeSk0iRlzlys4c7HiXLkP3idRf20oQ/roEUAh/A="
      "xddxdd.cachix.org-1:ay1HJyNDYmlSwj5NXQG065C8LfoqqKaTNCyzeixGjf8="
      "mio.cachix.org-1:FlupyyLPURqwdRqtPT/LBWKsXY7JKsDkzZQo2K6LeMM="

      # "cache.garnix.io:CTFPyKSLcx5RMJKfLo5EEPUObbA78b0YQ2DTCJXqr9g="
    ];
  };
}
