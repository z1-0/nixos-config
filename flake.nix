{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin";
    home-manager.url = "github:nix-community/home-manager";

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      flake = false;
    };

    noctalia-official-plugins = {
      url = "github:noctalia-dev/official-plugins";
      flake = false;
    };

    noctalia-community-plugins = {
      url = "github:noctalia-dev/community-plugins";
      flake = false;
    };

    zskills = {
      url = "github:z1-0/zskills";
      flake = false;
    };

    agenix.url = "github:ryantm/agenix";
    agenix.inputs.nixpkgs.follows = "nixpkgs";

    stylix.url = "github:nix-community/stylix";
    stylix.inputs.nixpkgs.follows = "nixpkgs";

    git-hooks-nix.url = "github:cachix/git-hooks.nix";
    git-hooks-nix.inputs.nixpkgs.follows = "nixpkgs";

    nur.url = "github:nix-community/NUR";
    nur.inputs.nixpkgs.follows = "nixpkgs";

    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";

    magpie.url = "github:yetone/magpie-releases";
    magpie.inputs.nixpkgs.follows = "nixpkgs";

    ah.url = "github:z1-0/ah.sh";
    skills.url = "github:z1-0/skills-nix";
    llm-agents.url = "github:numtide/llm-agents.nix";

    _.url = "github:z1-0/sylvan";
  };

  outputs = _: _._ _ ./.;
}
