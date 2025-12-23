let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-25.11";
  npkgs = import nixpkgs { config = {}; overlays = []; };
in { pkgs ? npkgs, ...}: {
  librepods = pkgs.callPackage ./librepods {};
} // pkgs
