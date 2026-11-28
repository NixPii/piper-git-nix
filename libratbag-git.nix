{
  pkgs,
  src,
  lib ? pkgs.lib,
  ...
}:
pkgs.libratbag.overrideAttrs (old: {
  version = "git-${
    if src ? shortRev
    then src.shortRev
    else "git"
  }";
  inherit src;
  doCheck = false;

  # Don't reapply an upstream fix already present in Git.
  patches =
    builtins.filter
    (patch:
      !(lib.hasInfix
        "1f4efda9553a5efbbd5be49def22f993ef1410ca"
        (toString patch)))
    (old.patches or []);

  meta = {
    description = "Configuration library for gaming mice, git master branch version";
    homepage = "https://github.com/libratbag/libratbag";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [nixpii];
    platforms = lib.platforms.linux;
  };
})
