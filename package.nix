# @path: ~/projects/nixproj/derivations/baidunetdisk/nix/package.nix
# @anthor: redskaber
# @datetime: 2026-02-16
# @description: nix derivation build for baidunetdisk

{ pkgs ? import <nixpkgs> {} }:
let
  inherit (pkgs) lib;
  rustPlatform = pkgs.rustPlatform;

  sources = import ./sources.nix { inherit (pkgs) fetchFromGitHub; };
  source =
    sources.${pkgs.stdenv.hostPlatform.system}
    or (throw "Unsupported system: ${pkgs.stdenv.hostPlatform.system}");

in rustPlatform.buildRustPackage {
  pname = "cnmplayer";
  version = source.version;
  src = source.src;
  cargoHash = "sha256-7eANo0dLi7EPVLVgBvkGVHESZrKsskEJ8x0fwot+bPo=";
  nativeBuildInputs = with pkgs; [
    pkg-config
    cmake
  ];
  buildInputs = with pkgs; [
    alsa-lib
    dbus
    chromaprint
    glib
    chafa
  ];
  RUSTFLAGS = "-C target-cpu=native";

  meta = with lib; {
    description = "TUI Netease Cloud Music Player";
    homepage = "https://github.com/professor-lee/CNMPlayer";
    license = licenses.agpl3Only;
    platforms = [ "x86_64-linux" ];
    maintainers = [ redskaber ];
  };
}

