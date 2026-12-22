{
  stdenvNoCC,
  fetchurl,
}:

let
  version = "0.8.0";
  sources = {
    aarch64-darwin = {
      url = "https://github.com/ivankovic/omnidiff/releases/download/v${version}/omnidiff-aarch64-apple-darwin.tar.gz";
      hash = "sha256-YQrrXssXn9dPOSVK43C/5oouIEvSJz6WVZDyrKwMBVU=";
    };
    x86_64-linux = {
      url = "https://github.com/ivankovic/omnidiff/releases/download/v${version}/omnidiff-x86_64-unknown-linux-musl.tar.gz";
      hash = "sha256-AvUyTdsUaxrJUA3yaAlXZbammyk6LgU5IHJXBcy/iEM=";
    };
  };
  source =
    sources.${stdenvNoCC.hostPlatform.system}
      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
in
stdenvNoCC.mkDerivation {
  pname = "omnidiff";
  inherit version;

  src = fetchurl {
    inherit (source) url hash;
  };

  sourceRoot = ".";

  installPhase = ''
    runHook preInstall
    install -Dm755 omnidiff $out/bin/omnidiff
    runHook postInstall
  '';

  meta = {
    description = "Content-aware diff tool for code and binary assets";
    homepage = "https://github.com/ivankovic/omnidiff";
    platforms = builtins.attrNames sources;
    mainProgram = "omnidiff";
  };
}
