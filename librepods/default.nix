{
  stdenv,
  fetchFromGitHub,
  pkgs
}:

stdenv.mkDerivation rec {
  pname = "librepods";
  version = "v0.2.0-alpha";

  src = "${fetchFromGitHub {
    owner = "kavishdevar";
    repo = "librepods";
    rev = version;
    hash = "sha256-pD/Jb/wV91RlsiGl3SnGvQ11GNX37Y//CQHpIRyM/58=";
  }}/linux";

  nativeBuildInputs = with pkgs; [
    cmake
    pkg-config
    qt6.qtbase
    qt6.qttools
    qt6.qtconnectivity
    qt6.qtmultimedia
    qt6.wrapQtAppsNoGuiHook
  ];
}