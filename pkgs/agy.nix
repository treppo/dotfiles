{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "1.6.2";
  sources = {
    aarch64-darwin = {
      url = "https://github.com/google-antigravity/antigravity-cli/releases/download/${version}/agy_cli_mac_arm64.tar.gz";
      hash = "sha256-Tvzcc8ZNi0Ah8OqytEjakC+tjXOYxjL8Mt5mlk6C5Zo=";
    };
    x86_64-linux = {
      url = "https://github.com/google-antigravity/antigravity-cli/releases/download/${version}/agy_cli_linux_x64.tar.gz";
      hash = "sha256-XSeysl+KFCgVv0Etmgu95eDLpIOfBGFuYDLxQrGQc2o=";
    };
  };
  source =
    sources.${stdenv.hostPlatform.system}
      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation {
  pname = "agy";
  inherit version;

  src = fetchurl {
    inherit (source) url hash;
  };

  sourceRoot = ".";

  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];

  dontBuild = true;
  dontStrip = stdenv.hostPlatform.isDarwin;

  installPhase = ''
    runHook preInstall
    install -Dm755 antigravity $out/bin/agy
    runHook postInstall
  '';

  meta = {
    description = "Terminal-first interface for Google Antigravity";
    homepage = "https://github.com/google-antigravity/antigravity-cli";
    platforms = builtins.attrNames sources;
    mainProgram = "agy";
  };
}
