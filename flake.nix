# Packages for my Nix profile, like the Brewfiles but with Nix.
#
#   nix profile add ~/workspace/dotfiles   # once per machine
#   nix profile upgrade dotfiles           # after editing this file
#   nix flake update && nix profile upgrade dotfiles   # newer versions; commit flake.lock
#
# Nix only reads files git tracks, so `git add` a new file before upgrading.
{
  description = "Packages for my Nix profile";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    # Not following our nixpkgs: render-press builds with the nixpkgs its CI tests.
    render-press.url = "github:maxburs/render-press";
  };

  outputs =
    { nixpkgs, render-press, ... }:
    let
      systems = [
        "aarch64-darwin"
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.buildEnv {
            name = "dotfiles-profile";
            paths = [
              render-press.packages.${system}.default
            ];
          };
        }
      );
    };
}
