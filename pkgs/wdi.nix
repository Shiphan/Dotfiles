{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage {
  pname = "wdi";
  version = "unstable-2024-09-12";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "Shiphan";
    repo = "wdi";
    rev = "30055e5cefbcf495e54650f4cac5617cb14a4a99";
    hash = "sha256-pt/AawfZIBSAlzohCRVsuHuO/3whKofJRwixw6qPnBA=";
  };

  cargoHash = "sha256-Zglw9i1j6Gy+YXdol5UiRuHlnJEHdTAT/WY7Ged9WKo=";

  meta = {
    description = "Walk through Directory with Interface";
    homepage = "https://github.com/Shiphan/wdi";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ shiphan ];
    mainProgram = "wtdwi";
  };
}
