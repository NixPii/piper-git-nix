{
  description = "libratbag/piper built from git master";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    libratbag-src = {
      url = "github:libratbag/libratbag";
      flake = false;
    };
    piper-src = {
      url = "github:libratbag/piper";
      flake = false;
    };
  };

  outputs = {
    self,
    nixpkgs,
    libratbag-src,
    piper-src,
    ...
  }: let
    systems = ["x86_64-linux"];
    forAllSystems = nixpkgs.lib.genAttrs systems;
  in {
    packages = forAllSystems (system: let
      pkgs = nixpkgs.legacyPackages.${system};

      libratbag-git = import ./libratbag-git.nix {
        inherit pkgs;
        src = libratbag-src;
        rev = libratbag-src.shortRev or (if libratbag-src ? rev then builtins.substring 0 7 libratbag-src.rev else "dirty");
      };
      piper-git = import ./piper-git.nix {
        inherit pkgs;
        src = piper-src;
        rev = piper-src.shortRev or (if piper-src ? rev then builtins.substring 0 7 piper-src.rev else "dirty");
      };
    in {
      inherit libratbag-git piper-git;
      default = pkgs.symlinkJoin {
        name = "libratbag-piper-git";
        paths = [libratbag-git piper-git];
      };
    });
  };
}
