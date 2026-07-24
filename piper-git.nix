{
  pkgs,
  src,
}:
pkgs.piper.overrideAttrs (old: {
  version = "git-${src.shortRev or "dirty"}";
  inherit src;
  doCheck = false;
})
