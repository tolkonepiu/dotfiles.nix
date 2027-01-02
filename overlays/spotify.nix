_: final: prev: {
  spotify =
    if prev.stdenv.hostPlatform.isDarwin
    then
      # shortcut: the CDN URL changes in place, remove once the upstream source works in CI.
      prev.spotify.overrideAttrs {
        version = "1.3.14.3042";
        src = final.fetchurl {
          url = "https://download.scdn.co/SpotifyARM64.dmg";
          hash = "sha256-wQxHrI8XAaA3W2ogIptM2uVkZ9hnR3cau7UyWh0mhPI=";
        };
      }
    else prev.spotify;
}
