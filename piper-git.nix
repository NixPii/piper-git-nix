{
  pkgs,
  src,
  ...
}:
pkgs.piper.overrideAttrs (old: {
  version = "git-${if src ? shortRev then src.shortRev else "git"}";
  inherit src;
  doCheck = false;
})
