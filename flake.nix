{
  description = "Development shells";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    galois-flakes.url = "github:GaloisInc/flakes";
  };

  outputs = { self, nixpkgs, galois-flakes }:
    let
      supportedSystems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    in {
      devShells = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          galois = galois-flakes.packages.${system};
        in {
          basic = pkgs.mkShell {
            packages = [
              pkgs.gnumake
              pkgs.autoconf
              pkgs.automake
              pkgs.cmake
            ];
          };

          haskell = pkgs.mkShell {
            packages = [
              pkgs.ghc
              pkgs.cabal-install
              # pkgs.stack
              pkgs.haskell-language-server
              pkgs.haskellPackages.fourmolu
            ];
          };

          rust = pkgs.mkShell {
            packages = [
              pkgs.rustc
              pkgs.cargo
              pkgs.rustfmt
              pkgs.clippy
              pkgs.rust-analyzer
            ];
          };

          go = pkgs.mkShell {
            packages = [
              pkgs.go
              pkgs.gopls
              pkgs.golangci-lint
            ];
          };

          lean4 = pkgs.mkShell {
            packages = [
              pkgs.lean4
              pkgs.elan
              pkgs.gnumake
            ];
          };

          solver = pkgs.mkShell {
            packages = [
              galois.z3.v4_13_0
              # galois.cvc4.v1_8
              galois.cvc5.v1_1_2
              # galois.yices.v2_6_4
              galois.boolector.v3_2_3
              # galois.bitwuzla.v0_3_0
              # galois.stp.v2_3_3
              # galois.abc.v2024_03_19
            ];
          };
        });
    };
}
