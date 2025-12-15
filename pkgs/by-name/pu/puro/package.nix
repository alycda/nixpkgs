{
  lib,
  buildDartApplication,
  fetchFromGitHub,
}:

let
  version = "1.5.0";

  src = fetchFromGitHub {
    owner = "pingbird";
    repo = "puro";
    tag = version;
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  };
in
buildDartApplication {
  pname = "puro";
  inherit version;

  src = "${src}/puro";

  pubspecLock = lib.importJSON ./pubspec.lock.json;

  meta = {
    description = "A powerful tool for installing and upgrading Flutter versions";
    homepage = "https://puro.dev";
    changelog = "https://github.com/pingbird/puro/blob/master/puro/CHANGELOG.md";
    license = lib.licenses.bsd3;
    mainProgram = "puro";
    maintainers = with lib.maintainers; [ ];
  };
}
