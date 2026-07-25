{
  pkgs,
  src,
  lib ? pkgs.lib,
  ...
}:
pkgs.piper.overrideAttrs (old: {
  version = "git-${if src ? shortRev then src.shortRev else "git"}";
  inherit src;
  doCheck = false;

  meta = {
     description = "GTK frontend for ratbagd mouse config daemon, github master branch version";
     mainProgram = "piper";
     homepage = "https://github.com/libratbag/piper";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ nixpii ];
     platforms = lib.platforms.linux;

  };
})
