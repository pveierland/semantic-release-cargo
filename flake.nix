{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    crane.url = "github:ipetkov/crane";
  };

  outputs = {
    self,
    nixpkgs,
    crane,
  }: let
    forEachSystem = nixpkgs.lib.genAttrs [
      "aarch64-darwin"
      "aarch64-linux"
      "x86_64-darwin"
      "x86_64-linux"
    ];
  in {
    packages = forEachSystem (system: let
      craneDerivations = nixpkgs.legacyPackages.${system}.callPackage ./nix/default.nix {
        inherit crane;
      };
    in {
      default = craneDerivations.myCrate;
    });
  };
}
