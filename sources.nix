# @path: ~/projects/nixproj/derivations/CNMPlayer/sources.nix
# @anthor: redskaber
# @datetime: 2026-04-24
# @description: nix derivation build for CNMPlayer sources
# https://github.com/professor-lee/CNMPlayer
#
# ❯ nix-prefetch-url <url>
# ❯ nix hash convert --hash-algo sha256 --from nix32 <nix-base32>


{ fetchFromGitHub }:
{
  x86_64-linux = {
    version = "0.4.0";
    src = fetchFromGitHub {
      owner = "professor-lee";
      repo = "CNMPlayer";
      rev = "63a015eab225eabe98e543f2376eb84df8605628";
      hash = "sha256-EB9WWHwdSdGJnAyzSwNc8APpG+j5/z/ttjnDPDe5zCg=";
    };
  };
}


