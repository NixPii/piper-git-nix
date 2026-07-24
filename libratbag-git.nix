{
  pkgs,
  src,
}:
pkgs.libratbag.overrideAttrs (old: {
  version = "git-${src.shortRev or "dirty"}";
  inherit src;
  doCheck = false;
})
