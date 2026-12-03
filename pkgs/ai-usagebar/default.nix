{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  makeWrapper,
  procps,
  xdg-utils,
}:
stdenv.mkDerivation rec {
  pname = "ai-usagebar";
  version = "1.57.0";

  src = fetchurl {
    url = "https://github.com/akitaonrails/ai-usagebar/releases/download/v${version}/ai-usagebar-linux-x86_64.tar.gz";
    hash = "sha256-ezvj7Z+y4PvJiYsMxFNM/4k5+JCRkrqdItmYPiyhxw0=";
  };

  sourceRoot = ".";

  nativeBuildInputs = [
    autoPatchelfHook
    makeWrapper
  ];

  buildInputs = [ stdenv.cc.cc.lib ];

  installPhase = ''
    runHook preInstall

    install -Dm755 ai-usagebar $out/bin/ai-usagebar
    install -Dm755 ai-usagebar-tui $out/bin/ai-usagebar-tui
    install -Dm644 config.example.toml $out/share/ai-usagebar/config.example.toml

    for bin in ai-usagebar ai-usagebar-tui; do
      wrapProgram "$out/bin/$bin" \
        --prefix PATH : ${
          lib.makeBinPath [
            procps
            xdg-utils
          ]
        }
    done

    runHook postInstall
  '';

  meta = {
    description = "AI plan usage CLI and TUI for status bars";
    homepage = "https://github.com/akitaonrails/ai-usagebar";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    mainProgram = "ai-usagebar";
  };
}
