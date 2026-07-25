{
  pkgs,
  src,
  ...
}:
pkgs.libratbag.overrideAttrs (old: {
  version = "git-${if src ? shortRev then src.shortRev else "git"}";
  inherit src;
  doCheck = false;
})
