_: _: prev:
if prev.stdenv.hostPlatform.isDarwin
then {
  gfxstream = prev.gfxstream.overrideAttrs (old: {
    # shortcut: backport NixOS/nixpkgs@4e7604256f34 until it reaches nixpkgs-unstable.
    postPatch =
      old.postPatch
      + ''
        substituteInPlace host/gl/glestranslator/EGL/MacNative.m \
          --replace-quiet 'IOSurfaceRef* surface = (IOSurfaceRef*)iosurface;' 'IOSurfaceRef surface = (IOSurfaceRef)iosurface;'
      '';
  });
}
else {}
