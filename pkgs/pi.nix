{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "1.11.0";
  sources = {
    aarch64-darwin = {
      url = "https://github.com/earendil-works/pi/releases/download/v${version}/pi-darwin-arm64.tar.gz";
      hash = "sha256-RGKFg7NU6m7TZSvvyPvt/96mNwhs2EXS4Q6DR/JDZiE=";
    };
    x86_64-linux = {
      url = "https://github.com/earendil-works/pi/releases/download/v${version}/pi-linux-x64.tar.gz";
      hash = "sha256-NH4vnyoz7KCLYFh+In6pJidyvx80Rwipt/wx99K8tro=";
    };
  };
  source =
    sources.${stdenv.hostPlatform.system}
      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation {
  pname = "pi";
  inherit version;

  src = fetchurl {
    inherit (source) url hash;
  };

  sourceRoot = "pi";

  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];

  dontBuild = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/lib/pi $out/bin
    cp -r . $out/lib/pi/
    chmod +x $out/lib/pi/pi
    ln -s $out/lib/pi/pi $out/bin/pi
    runHook postInstall
  '';

  meta = {
    description = "Minimal, extensible AI coding agent toolkit";
    homepage = "https://github.com/earendil-works/pi";
    platforms = builtins.attrNames sources;
    mainProgram = "pi";
  };
}
