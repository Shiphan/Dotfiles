{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:

buildGoModule (finalAttrs: {
  pname = "snackdaemon";
  version = "0.4.1";
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "Shiphan";
    repo = "snackdaemon";
    rev = "v${finalAttrs.version}";
    hash = "sha256-NFFqB5diAFrshxZoyEPOOt3lv4izxxsuQf1SfFG6IIw=";
  };

  vendorHash = null;

  ldflags = [
    "-s"
    "-w"
  ];

  meta = {
    description = "Daemon for snackbar";
    homepage = "https://github.com/Shiphan/snackdaemon";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ shiphan ];
    mainProgram = "snackdaemon";
  };
})
