{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "0.7.1";
  sources = {
    aarch64-darwin = {
      cli = {
        url = "https://github.com/Ataraxy-Labs/weave/releases/download/v${version}/weave-cli-aarch64-apple-darwin.tar.gz";
        hash = "sha256-T1Wdl+u7BzbFWeEirsdIj0f6+kBSqacQL6XHBiD5qmo=";
      };
      driver = {
        url = "https://github.com/Ataraxy-Labs/weave/releases/download/v${version}/weave-driver-aarch64-apple-darwin.tar.gz";
        hash = "sha256-f7bKW3M7WTTezuVDBSQGXdyzfAJzcfpI3QBFTb+K9Hg=";
      };
      mcp = {
        url = "https://github.com/Ataraxy-Labs/weave/releases/download/v${version}/weave-mcp-aarch64-apple-darwin.tar.gz";
        hash = "sha256-5zDbw1rFVSSvpknKcnWnFttpClsmkPRN9Y6mJQNXn6Y=";
      };
    };
    x86_64-linux = {
      cli = {
        url = "https://github.com/Ataraxy-Labs/weave/releases/download/v${version}/weave-cli-x86_64-unknown-linux-gnu.tar.gz";
        hash = "sha256-XAERY8SXqWmloEKvP8ZGAv2ywJGY+HLYZSLensitlrE=";
      };
      driver = {
        url = "https://github.com/Ataraxy-Labs/weave/releases/download/v${version}/weave-driver-x86_64-unknown-linux-gnu.tar.gz";
        hash = "sha256-yrkuYvZzIShQ9QiQMcWdOB1b+z2J17+0kWR80/n7zRk=";
      };
      mcp = {
        url = "https://github.com/Ataraxy-Labs/weave/releases/download/v${version}/weave-mcp-x86_64-unknown-linux-gnu.tar.gz";
        hash = "sha256-DZtXvp0CXf5FPzHKBL+z+SpEg1frG6DzhiGNBxgAFng=";
      };
    };
  };
  platform =
    sources.${stdenv.hostPlatform.system}
      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
in
stdenv.mkDerivation {
  pname = "weave";
  inherit version;

  dontUnpack = true;
  dontBuild = true;
  dontStrip = stdenv.hostPlatform.isDarwin;

  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    tar -xzf ${fetchurl platform.cli} -C $out/bin
    tar -xzf ${fetchurl platform.driver} -C $out/bin
    tar -xzf ${fetchurl platform.mcp} -C $out/bin
    chmod 755 $out/bin/weave $out/bin/weave-driver $out/bin/weave-mcp
    runHook postInstall
  '';

  meta = {
    description = "Entity-level semantic merge driver for Git";
    homepage = "https://github.com/Ataraxy-Labs/weave";
    platforms = builtins.attrNames sources;
    mainProgram = "weave";
  };
}
