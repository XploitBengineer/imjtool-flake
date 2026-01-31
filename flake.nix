{
  description = "Flake for imjtool";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachSystem [ "x86_64-linux" ] (system:
      let pkgs = nixpkgs.legacyPackages.${system};
      in {
        packages.default = pkgs.stdenv.mkDerivation {
          pname = "imjtool";
          version = "2.0";

          src = pkgs.fetchurl {
            url = "http://newandroidbook.com/tools/imjtool.tgz";
            sha256 = "1krqrp9s3k7fizpfv00cr4h3ygp4h5kam1mh2cmy6wm0sq5ahiaf";
          };

          sourceRoot = ".";
          nativeBuildInputs = [ pkgs.autoPatchelfHook ];
          buildInputs = [ pkgs.lz4 pkgs.zlib pkgs.xz pkgs.bzip2 ];

          installPhase = ''
            install -m755 -D imjtool.ELF64 $out/bin/imjtool
          '';
          meta = with pkgs.lib; {
            description = "A tool to unpacking Android boot and system images";
            homepage = "http://newandroidbook.com/tools/imjtool.html";
            platforms = [ "x86_64-linux" ];
            mainProgram = "imjtool";
          };
        };

        apps.default =
          flake-utils.lib.mkApp { drv = self.packages.${system}.default; };

        devShells.default =
          pkgs.mkShell { buildInputs = [ self.packages.${system}.default ]; };
      });
}
