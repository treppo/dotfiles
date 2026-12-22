{
  stdenvNoCC,
  fetchurl,
}:

let
  version = "0.0.13";
  sources = {
    aarch64-darwin = {
      url = "https://github.com/orangekame3/paclear/releases/download/v${version}/paclear_Darwin_arm64.tar.gz";
      hash = "sha256-CvQ3T+4015b7BywW/d6S3xCUKM53hh6Ob84EeSjCDjs=";
    };
    x86_64-linux = {
      url = "https://github.com/orangekame3/paclear/releases/download/v${version}/paclear_Linux_x86_64.tar.gz";
      hash = "sha256-MILLv5GoqJXYc0vU5mSCBpLJFi+9YC+jZ1t/kkB1asM=";
    };
  };
  source =
    sources.${stdenvNoCC.hostPlatform.system}
      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
in
stdenvNoCC.mkDerivation {
  pname = "paclear";
  inherit version;

  src = fetchurl {
    inherit (source) url hash;
  };

  sourceRoot = ".";

  installPhase = ''
    runHook preInstall
    install -Dm755 paclear $out/bin/paclear
    runHook postInstall
  '';

  meta = {
    description = "Terminal clear command with Pac-Man animation";
    homepage = "https://github.com/orangekame3/paclear";
    platforms = builtins.attrNames sources;
    mainProgram = "paclear";
  };
}
