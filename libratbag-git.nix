{
  pkgs,
  src,
  lib ? pkgs.lib,
  ...
}:
pkgs.libratbag.overrideAttrs (old: {
  version = "git-${if src ? shortRev then src.shortRev else "git"}";
  inherit src;
  doCheck = false;

  meta = {
    description = "Configuration library for gaming mice, git master branch version";
    homepage = "https://github.com/libratbag/libratbag";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ nixpii ];
    platforms = lib.platforms.linux;
  };
}) 


